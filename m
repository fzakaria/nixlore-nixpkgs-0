From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.logfire: init at 4.6.0
Date: Tue, 27 Jan 2026 04:58:22 +0000
Message-ID: <483105.rc2730253769@nixpkgs.nixlore.dev>
In-Reply-To: <483105.rc2723330872@nixpkgs.nixlore.dev>
References: <483105@nixpkgs.nixlore.dev> <483105.rc2723330872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483105#discussion_r2730253769
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logfire/default.nix b/pkgs/development/python-modules/logfire/default.nix
> @@ -0,0 +1,202 @@
> [...]
> +  sqlmodel,
> +  structlog,
> +  testcontainers,
> +}:
> +
> +let
> +  logfire-api = callPackage ./logfire-api.nix { };
> +in

I had done that initially, and now that I read the package description again, it makes sense to expose it.
