From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 15:16:57 +0000
Message-ID: <506976.rc3040160649@nixpkgs.nixlore.dev>
In-Reply-To: <506976.rc3039523667@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.rc3039523667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3040160649
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,411 @@
> [...]
> +        ]
> +        ++ userPasswordFiles
> +        ++ orgPrivateKeyFiles
> +        ++ cacheSigningKeyFiles
> +        ++ apiKeyFiles;
> +      };
> +
> +      environment = {

don't think so.
