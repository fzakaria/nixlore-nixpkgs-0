From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin linux-builder drop-in solution with Rosetta support
Date: Sun, 02 Aug 2026 15:49:30 +0000
Message-ID: <544193.rc3699583479@nixpkgs.nixlore.dev>
In-Reply-To: <544193.rc3652245653@nixpkgs.nixlore.dev>
References: <544193@nixpkgs.nixlore.dev> <544193.rc3652245653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544193#discussion_r3699583479
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vm-base.nix b/nixos/modules/virtualisation/vm-base.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +let
> +  cfg = config.virtualisation;
> +in
> +{
> +  options = {
> +
> +    virtualisation.memorySize = lib.mkOption {

Thank you for the quick feedback.

Do you have some material on your thoughts about the design choices and how you intend/plan to fix them?
