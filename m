From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glitchtip: 6.1.8 -> 6.2.0
Date: Tue, 30 Jun 2026 22:45:38 +0000
Message-ID: <537198.rc3502242985@nixpkgs.nixlore.dev>
In-Reply-To: <537198.patch.4a121cc25a66@nixpkgs.nixlore.dev>
References: <537198@nixpkgs.nixlore.dev> <537198.patch.4a121cc25a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537198#discussion_r3502242985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
> @@ -13,6 +13,7 @@ let
>      self = python;
>      packageOverrides = final: prev: {
>        django = final.django_6;
> +      gt_rust = final.callPackage ./gt_rust.nix { };

```suggestion
      glitchtip-rust = final.callPackage ./glitchtip-rust.nix { };
```
