From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-rs: 0.2.2 -> 0.2.3
Date: Wed, 14 Oct 2026 15:15:25 +0000
Message-ID: <574022.rc4272657770@nixpkgs.nixlore.dev>
In-Reply-To: <574022.patch.87a1c8e4c5fa@nixpkgs.nixlore.dev>
References: <574022@nixpkgs.nixlore.dev> <574022.patch.87a1c8e4c5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574022#discussion_r4272657770
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvme-rs/package.nix b/pkgs/by-name/nv/nvme-rs/package.nix
> @@ -11,16 +11,16 @@
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "nvme-rs";
> -  version = "0.2.2";
> +  version = "0.2.3";

```suggestion
  version = "0.2.3";
  __structuredAttrs = true;
```
