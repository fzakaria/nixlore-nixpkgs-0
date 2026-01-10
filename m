From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 21:28:25 +0000
Message-ID: <472219.rc2678995660@nixpkgs.nixlore.dev>
In-Reply-To: <472219.patch.f68a96015865@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev> <472219.patch.f68a96015865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#discussion_r2678995660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.md b/nixos/modules/services/web-apps/keycloak.md
> @@ -54,6 +54,30 @@ The path should be provided as a string, not a Nix path, since Nix
>  paths are copied into the world readable Nix store.
>  :::
>  
> +## Unix socket authentication {#module-services-keycloak-unix-socket}

Not sure if this should be an option to just set up the DB and everything.
