From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.6.0
Date: Tue, 28 Jul 2026 01:24:07 +0000
Message-ID: <546443.rc3662085943@nixpkgs.nixlore.dev>
In-Reply-To: <546443@nixpkgs.nixlore.dev>
References: <546443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546443#discussion_r3662085943
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
> @@ -6,9 +6,10 @@
> [...]
> +  zoxide,
>  }:
>  let
> -  version = "1.3.3";
> +  version = "1.6.0";
>    tag = "v${version}";
>  in
>  buildGoModule {

```suggestion
buildGoModule (finalAttrs: {
```
Up to you, but this might *not* be a bad idea while we're already here.

Edit: Missed the "not" originally
