From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] keycloak.plugins: unbreak maven 3.9.16 builds, modernize, add MFA authenticators
Date: Tue, 14 Jul 2026 11:55:25 +0000
Message-ID: <541744.rc3578709406@nixpkgs.nixlore.dev>
In-Reply-To: <541744.patch.b8e3bc8ec68b@nixpkgs.nixlore.dev>
References: <541744@nixpkgs.nixlore.dev> <541744.patch.b8e3bc8ec68b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541744#discussion_r3578709406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/keycloak-2fa-app-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-2fa-app-authenticator/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-SR0jnnS7zz0c9hyXkNw/p+fT2lfUTzHWDfpIRskSneQ=";
> +  };
> +
> +  mvnHash =
> +    let
> +      mvnHashes = {
> +        "aarch64-darwin" = "sha256-D7inbJCs8r2RWY4TJMmxpiDPxy+o3xvdklzWNd5uZXk=";
> +        "aarch64-linux" = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";

That's the fake hash
