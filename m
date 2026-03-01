From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ory-hydra: init at 25.4.0
Date: Sun, 01 Mar 2026 20:14:34 +0000
Message-ID: <495436.rc2869749748@nixpkgs.nixlore.dev>
In-Reply-To: <495436.rc2869646275@nixpkgs.nixlore.dev>
References: <495436@nixpkgs.nixlore.dev> <495436.rc2869646275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495436#discussion_r2869749748
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/ory-hydra/package.nix b/pkgs/by-name/or/ory-hydra/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/ory/hydra/v2/driver/config.Version=v${finalAttrs.version}"
> +    "-X github.com/ory/hydra/v2/driver/config.Commit=${finalAttrs.src.rev}"
> +  ];
> +
> +  meta = {
> +    description = "Ory Hydra - OpenID Certified™ OAuth 2.0 Server and OpenID Connect Provider";

implemented
