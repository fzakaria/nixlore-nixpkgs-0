From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: add unix socket support
Date: Sun, 07 Sep 2025 19:34:16 +0000
Message-ID: <440968.rc2328816394@nixpkgs.nixlore.dev>
In-Reply-To: <440968.patch.db6b050cf185@nixpkgs.nixlore.dev>
References: <440968@nixpkgs.nixlore.dev> <440968.patch.db6b050cf185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440968#discussion_r2328816394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keycloak/package.nix b/pkgs/by-name/ke/keycloak/package.nix
> @@ -58,6 +60,10 @@ stdenv.mkDerivation (finalAttrs: {
>      }
>      ${lib.concatMapStringsSep "\n" (pl: "install_plugin ${lib.escapeShellArg pl}") plugins}
>    ''
> +  + ''
> +    ln -s ${junixsocket-common}/share/java/* providers/
> +    ln -s ${junixsocket-native-common}/share/java/* providers/
> +  ''
>    + ''

```suggestion

```
