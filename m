From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release: stop building for `x86_64-darwin`
Date: Tue, 23 Jun 2026 00:33:19 +0000
Message-ID: <493096.rc3456279534@nixpkgs.nixlore.dev>
In-Reply-To: <493096.rc3456142945@nixpkgs.nixlore.dev>
References: <493096@nixpkgs.nixlore.dev> <493096.rc3456142945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493096#discussion_r3456279534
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

See above.
