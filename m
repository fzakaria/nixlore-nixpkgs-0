From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: fix build with system aws-lc
Date: Tue, 17 Nov 2026 13:23:30 +0000
Message-ID: <589367.rc4600166122@nixpkgs.nixlore.dev>
In-Reply-To: <589367.patch.7c273663cb82@nixpkgs.nixlore.dev>
References: <589367@nixpkgs.nixlore.dev> <589367.patch.7c273663cb82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589367#discussion_r4600166122
X-GitHub-Login: SuperSandro2000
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

```suggestion
    # https://github.com/kpcyrd/sh4d0wup/commit/8c891c976de90d4bc00a264bad19262d28bd3f45
```
we want to use a stable link
