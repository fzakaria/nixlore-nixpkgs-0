From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blogr-cli: init at 0.5.1
Date: Sun, 25 Oct 2026 23:53:34 +0000
Message-ID: <579017.rc4373002067@nixpkgs.nixlore.dev>
In-Reply-To: <579017.patch.9d674350e27b@nixpkgs.nixlore.dev>
References: <579017@nixpkgs.nixlore.dev> <579017.patch.9d674350e27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579017#discussion_r4373002067
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blogr-cli/package.nix b/pkgs/by-name/bl/blogr-cli/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "blogr-cli";
> +  version = "0.5.1";
> +

this needs `__structuredAttrs = true;`, see the `nixpkgs-vet` CI failure
