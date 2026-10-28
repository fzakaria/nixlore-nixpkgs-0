From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgfmt: init at 2.3.1
Date: Wed, 28 Oct 2026 09:39:55 +0000
Message-ID: <572165.rc4399008630@nixpkgs.nixlore.dev>
In-Reply-To: <572165.patch.39a544ee56a1@nixpkgs.nixlore.dev>
References: <572165@nixpkgs.nixlore.dev> <572165.patch.39a544ee56a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572165#discussion_r4399008630
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgfmt/package.nix b/pkgs/by-name/pg/pgfmt/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "pgfmt";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-JNlIrE+ppT6Vk/t0cy/7Nm+G4s6mHl32QeksR3Ec6CQ=";
> +  };
> +
> +  cargoHash = "sha256-DQH54QOd0BS4uIYA70yV0BNEY3SHyc18qqKr1Jbebe8=";
> +
> +  meta = {

Please add the changelog information to the metadata.

```suggestion
  meta = {
    changelog = "https://github.com/gmr/pgfmt/releases/tag/${finalAttrs.src.tag}";
```
