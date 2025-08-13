From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vuls: init
Date: Wed, 13 Aug 2025 22:04:43 +0000
Message-ID: <429283.rc2274747394@nixpkgs.nixlore.dev>
In-Reply-To: <429283.patch.dd6b706dd33e@nixpkgs.nixlore.dev>
References: <429283@nixpkgs.nixlore.dev> <429283.patch.dd6b706dd33e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429283#discussion_r2274747394
X-GitHub-Login: Erethon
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

```suggestion
    enable = lib.mkEnableOption "Vuls, an Agent-less vulnerability scanner for Linux, FreeBSD, Container, WordPress, Programming language libraries, Network devices.";
```
