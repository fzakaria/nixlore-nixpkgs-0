From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Mon, 29 Dec 2025 06:21:51 +0000
Message-ID: <474935.rc2650271170@nixpkgs.nixlore.dev>
In-Reply-To: <474935.patch.5397fa992814@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev> <474935.patch.5397fa992814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#discussion_r2650271170
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/btop.nix b/nixos/modules/programs/btop.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +let
> +  cfg = config.programs.btop;
> +in
> +{
> +  options = {
> +    programs.btop = {
> +      enable = lib.mkEnableOption "a setcap wrapper for btop";

```suggestion
      enable = lib.mkEnableOption "a setcap wrapper for btop that fixes CPU wattage and Intel GPU usage";
```
