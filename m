From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.8.0 -> 8.9.1
Date: Fri, 15 May 2026 16:30:22 +0000
Message-ID: <517800.rc3249581302@nixpkgs.nixlore.dev>
In-Reply-To: <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
References: <517800@nixpkgs.nixlore.dev> <517800.patch.d54c1af4af30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517800#discussion_r3249581302
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
> @@ -122,23 +114,31 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    patches = [
> +    # Custom fonts currently don't work on windows other than the main one,
> +    # which will causes some the text to look messed up. We want to include

NIT, otherwise LGTM
```suggestion
    # which causes some of the text to look messed up. We want to include
```
