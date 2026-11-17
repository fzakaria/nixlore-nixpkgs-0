From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: fix build with system aws-lc
Date: Tue, 17 Nov 2026 16:30:18 +0000
Message-ID: <589367.rc4602566613@nixpkgs.nixlore.dev>
In-Reply-To: <589367.rc4600166122@nixpkgs.nixlore.dev>
References: <589367@nixpkgs.nixlore.dev> <589367.rc4600166122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589367#discussion_r4602566613
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
> @@ -47,6 +49,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    '';
>  
>    checkInputs = [ sequoia-sq ];
> +  checkFlags = [
> +    # Ignored upstream, remove with the next release
> +    # https://github.com/kpcyrd/sh4d0wup/commit/8c891c976de9

Done, thank you!
