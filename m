From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sat, 10 Oct 2026 00:25:34 +0000
Message-ID: <549682.rc4235612213@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4233808744@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4233808744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4235612213
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,351 @@
> [...]
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" ];
> +      };
> +    };
> +
> +    services.mysql = {

good catch, thanks
