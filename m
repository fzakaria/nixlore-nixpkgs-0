From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] keycloak.plugins: add new plugins from extensions page
Date: Mon, 19 Jan 2026 10:07:17 +0000
Message-ID: <480442.rc2704086794@nixpkgs.nixlore.dev>
In-Reply-To: <480442.patch.781bcf372b51@nixpkgs.nixlore.dev>
References: <480442@nixpkgs.nixlore.dev> <480442.patch.781bcf372b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480442#discussion_r2704086794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix b/pkgs/by-name/ke/keycloak/keycloak-secrets-vault-provider/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +maven.buildMavenPackage rec {
> +  pname = "keycloak-secrets-vault-provider";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Nordix";
> +    repo = "keycloak-secrets-vault-provider";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
