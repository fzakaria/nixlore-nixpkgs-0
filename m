From: "poeschel" <poeschel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deye-dummycloud: init at c36009e
Date: Wed, 05 Nov 2025 22:10:11 +0000
Message-ID: <458603.rc2496353080@nixpkgs.nixlore.dev>
In-Reply-To: <458603.rc2494688086@nixpkgs.nixlore.dev>
References: <458603@nixpkgs.nixlore.dev> <458603.rc2494688086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458603#discussion_r2496353080
X-GitHub-Login: poeschel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/deye-dummycloud.nix b/nixos/modules/services/home-automation/deye-dummycloud.nix
> @@ -0,0 +1,58 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:
> +
> +with lib;

Yes, applied that. I hope I did understand you right.
