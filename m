From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuios: init at 0.3.4
Date: Sun, 26 Oct 2025 06:51:58 +0000
Message-ID: <455541.rc2463223159@nixpkgs.nixlore.dev>
In-Reply-To: <455541.patch.a330b01dc558@nixpkgs.nixlore.dev>
References: <455541@nixpkgs.nixlore.dev> <455541.patch.a330b01dc558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455541#discussion_r2463223159
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuios/package.nix b/pkgs/by-name/tu/tuios/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "tuios";
> +  version = "0.0.22";

0.0.23 just go out, would be nice if you could update
