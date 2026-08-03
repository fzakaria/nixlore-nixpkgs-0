From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Mon, 03 Aug 2026 16:42:36 +0000
Message-ID: <510274.rc3705960851@nixpkgs.nixlore.dev>
In-Reply-To: <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.patch.b476aa4791f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3705960851
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,144 +1,146 @@
> [...]
> -    src = fetchFromGitHub {
> -      owner = "stashapp";
> -      repo = "stash";
> -      tag = "v${finalAttrs.version}";
> -      hash = srcHash;
> +  version = "0.31.1";
> +  pnpmHash = "sha256-l7vQnLsroPCbbYWOdj+w9+1FegVCjdojGM8C5gOO9c8=";
> +  appDate = "2026-04-13 03:03:09";

This appears to be local time. See my comments on the update script. With those applied, the value becomes:
```suggestion
  appDate = "2026-04-13 01:48:00";
```
