From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various repart-image simplifications
Date: Sun, 01 Feb 2026 14:46:43 +0000
Message-ID: <485950.rc2751317774@nixpkgs.nixlore.dev>
In-Reply-To: <485950.patch.b690dd1f8d17@nixpkgs.nixlore.dev>
References: <485950@nixpkgs.nixlore.dev> <485950.patch.b690dd1f8d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485950#discussion_r2751317774
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-appliance.nix b/nixos/modules/image/repart-appliance.nix
> @@ -0,0 +1,10 @@
> [...]
> +{
> +  imports = map (module: "${modulesPath}/${module}") [
> +    "image/repart.nix"
> +    "profiles/image-based-appliance.nix"
> +    "profiles/bashless.nix"
> +  ];
> +
> +  boot.initrd.systemd.root = "gpt-auto";

This commit is unfinished.
