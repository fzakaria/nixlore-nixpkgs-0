From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bifrost: init at 2.3.2; nixos/bifrost: init
Date: Mon, 10 Aug 2026 21:38:46 +0000
Message-ID: <521236.rc3753583939@nixpkgs.nixlore.dev>
In-Reply-To: <521236.patch.2ee9483b47fd@nixpkgs.nixlore.dev>
References: <521236@nixpkgs.nixlore.dev> <521236.patch.2ee9483b47fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236#discussion_r3753583939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bifrost.nix b/nixos/modules/services/misc/bifrost.nix
> @@ -0,0 +1,207 @@
> [...]
> +      '';
> +    };
> +
> +    environment = lib.mkOption {
> +      type = types.attrsOf types.str;
> +      default = { };
> +      example = {
> +        OPENAI_API_KEY = "...";

We should not give insecure examples.
