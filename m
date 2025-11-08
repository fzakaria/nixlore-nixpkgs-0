From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: add missing licenses
Date: Sat, 08 Nov 2025 21:16:09 +0000
Message-ID: <459856.rc2507169685@nixpkgs.nixlore.dev>
In-Reply-To: <459856.patch.a1dc80ac3bbb@nixpkgs.nixlore.dev>
References: <459856@nixpkgs.nixlore.dev> <459856.patch.a1dc80ac3bbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459856#discussion_r2507169685
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/znc/modules.nix b/pkgs/applications/networking/znc/modules.nix
> @@ -139,6 +139,8 @@ in
>        description = "ZNC FiSH module";
>        homepage = "https://github.com/oilslump/znc-fish";
>        maintainers = [ lib.maintainers.offline ];
> +      # has no license
> +      licenses = lib.licenses.unfree;

```suggestion
      license = lib.licenses.unfree;
```
