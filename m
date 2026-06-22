From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: stop building for `x86_64-darwin`
Date: Mon, 22 Jun 2026 23:50:17 +0000
Message-ID: <493096.rc3456142945@nixpkgs.nixlore.dev>
In-Reply-To: <493096.patch.45dd7d3fb24b@nixpkgs.nixlore.dev>
References: <493096@nixpkgs.nixlore.dev> <493096.patch.45dd7d3fb24b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493096#discussion_r3456142945
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -251,33 +205,7 @@ let
>          */
>        ]
>        ++ collect isDerivation jobs.stdenvBootstrapTools
> -      ++ optionals supportDarwin.x86_64 [
> -        jobs.stdenv.x86_64-darwin

Same question as above, though this would require a few more packages for unstable.
