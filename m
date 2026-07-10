From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: deprecate `settings.ephemeral_node_inactivity_timeout`
Date: Fri, 10 Jul 2026 05:29:02 +0000
Message-ID: <540175.rc3556566832@nixpkgs.nixlore.dev>
In-Reply-To: <540175.rc3556484656@nixpkgs.nixlore.dev>
References: <540175@nixpkgs.nixlore.dev> <540175.rc3556484656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540175#discussion_r3556566832
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -110,6 +110,19 @@ in
>                example = "https://myheadscale.example.com:443";
>              };
>  
> +            node = {
> +              ephemeral = {
> +                inactivity_timeout = lib.mkOption {

I had it like that originally, forgot to revert during the weird eval error
