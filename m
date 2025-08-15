From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vuls: init
Date: Fri, 15 Aug 2025 07:37:23 +0000
Message-ID: <429283.rc2278464231@nixpkgs.nixlore.dev>
In-Reply-To: <429283.rc2274747394@nixpkgs.nixlore.dev>
References: <429283@nixpkgs.nixlore.dev> <429283.rc2274747394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429283#discussion_r2278464231
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vuls.nix b/nixos/modules/security/vuls.nix
> @@ -0,0 +1,56 @@
> [...]
> +let
> +  cfg = config.services.vuls;
> +in
> +{
> +  meta.maintainers = [ lib.maintainers.kashw2 ];
> +
> +  options.services.vuls = {
> +    enable = lib.mkEnableOption "Vuls, am Agent-less vulnerability scanner for Linux, FreeBSD, Container, WordPress, Programming language libraries, Network devices.";

Resolved in [0de640e](https://github.com/NixOS/nixpkgs/pull/429283/commits/0de640e9aae23dfe934fadf8275f01c5b555b4c7)
