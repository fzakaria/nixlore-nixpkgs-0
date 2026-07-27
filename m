From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergohaven-entropy: init at 0.3.1
Date: Mon, 27 Jul 2026 03:59:15 +0000
Message-ID: <531390.rc3654305619@nixpkgs.nixlore.dev>
In-Reply-To: <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
References: <531390@nixpkgs.nixlore.dev> <531390.patch.5807eb21eea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531390#discussion_r3654305619
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ergohaven-entropy.nix b/nixos/modules/programs/ergohaven-entropy.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ;
> +  inherit (lib.types) bool;
> +in
> +{
> +  options.programs.entropy = {
> +    enable = mkEnableOption "Entropy keyboard configurator";
> +
> +    enableVialUdevRules = mkOption {

I dont think we need a separate option for this, seems ok to always enable
