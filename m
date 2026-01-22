From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel: allow S.M.A.R.T monitoring
Date: Thu, 22 Jan 2026 12:45:52 +0000
Message-ID: <460730.rc2716767307@nixpkgs.nixlore.dev>
In-Reply-To: <460730.rc2716749216@nixpkgs.nixlore.dev>
References: <460730@nixpkgs.nixlore.dev> <460730.rc2716749216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460730#discussion_r2716767307
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -19,6 +19,29 @@ in
>      openFirewall = (lib.mkEnableOption "") // {
>        description = "Whether to open the firewall port (default 45876).";
>      };
> +    smartmon = {
> +      enable = lib.mkOption {
> +        default = true;
> +        example = false;

We could but since recent beszel update, the smart data are only retrieved when loading the hub.
I can find you the related release at beszel when I have time.
