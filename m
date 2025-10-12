From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.bpg_proxmox: init at 0.84.1
Date: Sun, 12 Oct 2025 03:15:14 +0000
Message-ID: <447750.rc2423307674@nixpkgs.nixlore.dev>
In-Reply-To: <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
References: <447750@nixpkgs.nixlore.dev> <447750.patch.f26770b12e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447750#discussion_r2423307674
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -213,7 +213,7 @@ rec {
>        mainTf = writeText "main.tf" ''
>          resource "random_id" "test" {}
>        '';
> -      terraform = terraform_1.withPlugins (p: [ p.random ]);
> +      terraform = terraform_1.withPlugins (p: [ p.hashicorp_random ]);

The opentofu test needs to be updated as well.
