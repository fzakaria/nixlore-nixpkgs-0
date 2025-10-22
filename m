From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Wed, 22 Oct 2025 16:03:01 +0000
Message-ID: <451977.rc2452599644@nixpkgs.nixlore.dev>
In-Reply-To: <451977.rc2449916759@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.rc2449916759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2452599644
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,176 @@
> [...]
> +      };
> +      default = { };
> +      description = ''
> +        Configuration for immich-kiosk. See
> +        <https://github.com/damongolding/immich-kiosk#configuration>
> +        for available options.
> +      '';
> +      example = lib.literalExpression ''

I'm not saying to put all of them there but you could put the ones in your example. Up to you of course
