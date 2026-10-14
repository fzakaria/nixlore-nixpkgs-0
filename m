From: "greyxp1" <greyxp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncr: init at 1.1.1
Date: Wed, 14 Oct 2026 01:23:37 +0000
Message-ID: <573488.rc4265806883@nixpkgs.nixlore.dev>
In-Reply-To: <573488.rc4265720504@nixpkgs.nixlore.dev>
References: <573488@nixpkgs.nixlore.dev> <573488.rc4265720504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573488#discussion_r4265806883
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ncr.nix b/nixos/modules/programs/ncr.nix
> @@ -0,0 +1,44 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = flake != "";

Yes you're right, fixed it!
