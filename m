From: "jwygoda" <jwygoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Tue, 20 Oct 2026 16:56:21 +0000
Message-ID: <438725.rc4327764666@nixpkgs.nixlore.dev>
In-Reply-To: <438725.rc4319544191@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.rc4319544191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4327764666
X-GitHub-Login: jwygoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,205 @@
> [...]
> +    assertions = [
> +      {
> +        assertion = builtins.intersectAttrs cfg.credentials cfg.environment == { };
> +        message = "services.atlantis.credentials and services.atlantis.environment must not define the same environment variable names.";
> +      }
> +    ];
> +
> +    environment.systemPackages = [ cfg.package ];

removed 🙂
