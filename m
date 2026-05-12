From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 4.1.2-unstable-2025-09-06 -> 4.1.4
Date: Tue, 12 May 2026 21:45:01 +0000
Message-ID: <519542.rc3230034706@nixpkgs.nixlore.dev>
In-Reply-To: <519542.patch.2b8ed1fe219e@nixpkgs.nixlore.dev>
References: <519542@nixpkgs.nixlore.dev> <519542.patch.2b8ed1fe219e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519542#discussion_r3230034706
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -30,13 +30,13 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "audit";
> -  version = "4.1.2-unstable-2025-09-06"; # fixes to non-static builds right after 4.1.2 release
> +  version = "4.1.4"; # fixes to non-static builds right after 4.1.2 release

I'm not sure in what context this comment was added, but maybe it can be removed now that we're back to a 'semver-esque' string (instead of `<version>-unstable-<date>`)?
(also it references 4.1.2 while this PR updates the package to 4.1.4)
