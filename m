From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvme-rs: 0.2.2 -> 0.2.3
Date: Thu, 15 Oct 2026 00:59:34 +0000
Message-ID: <574022.rc4277898398@nixpkgs.nixlore.dev>
In-Reply-To: <574022.rc4272657770@nixpkgs.nixlore.dev>
References: <574022@nixpkgs.nixlore.dev> <574022.rc4272657770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574022#discussion_r4277898398
X-GitHub-Login: hesiod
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

As this is a bot update PR, I'd suggest moving improvements like this to a separate PR
