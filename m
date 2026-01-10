From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] keycloak: add plugin, updates, and support for Unix socket auth
Date: Sat, 10 Jan 2026 21:27:07 +0000
Message-ID: <472219.rc2678994914@nixpkgs.nixlore.dev>
In-Reply-To: <472219.patch.7b6ad04342f3@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev> <472219.patch.7b6ad04342f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219#discussion_r2678994914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix b/pkgs/by-name/ke/keycloak/keycloak-remember-me-authenticator/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +maven.buildMavenPackage rec {
> +  pname = "keycloak-remember-me-authenticator";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Herdo";
> +    repo = "keycloak-remember-me-authenticator";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
