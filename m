From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: passthrough licenses and changelogs
Date: Wed, 07 Oct 2026 15:35:30 +0000
Message-ID: <570941.rc4208803394@nixpkgs.nixlore.dev>
In-Reply-To: <570941.patch.b5b9234b1541@nixpkgs.nixlore.dev>
References: <570941@nixpkgs.nixlore.dev> <570941.patch.b5b9234b1541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570941#discussion_r4208803394
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
> @@ -173,9 +173,11 @@ symlinkJoin {
>    meta = {
>      inherit (mpv-unwrapped.meta)
>        homepage
> +      changelogs
>        description
>        longDescription
>        maintainers
> +      licenses

```suggestion
      license
```
