From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Wed, 20 May 2026 16:47:10 +0000
Message-ID: <522004.rc3275639802@nixpkgs.nixlore.dev>
In-Reply-To: <522004.patch.a4cd2792c62b@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev> <522004.patch.a4cd2792c62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#discussion_r3275639802
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/truenas-incus-ctl/package.nix b/pkgs/by-name/tr/truenas-incus-ctl/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  vendorHash = "sha256-4mm28T6nWTe3UvwGJ1S7s09ZSRZjm6TGcTD13vazUa4=";
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A CLI tool for managing Incus volumes on TrueNAS";
> +    homepage = "https://github.com/truenas/truenas_incus_ctl";

```suggestion
    homepage = "https://github.com/truenas/truenas_incus_ctl";
    changelog = "https://github.com/truenas/truenas_incus_ctl/releases/tag/v${finalAttrs.version}";
```
