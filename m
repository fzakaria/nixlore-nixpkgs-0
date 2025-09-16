From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:21:23 +0000
Message-ID: <442904.rc2352867929@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352867929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,402 @@
> [...]
> +  portmasterUI = buildNpmPackage rec {
> +    pname = "portmaster-ui";
> +    version = "2.0.25";
> +    src = fetchFromGitHub {
> +      owner = "safing";
> +      repo = "portmaster";
> +      rev = "v${version}";
> +      sha256 = "sha256-WNiL8csCpTqXWUbGLR4I7i+uVRVbxBBa63EcX99Rjuw=";

```suggestion
      hash = "sha256-WNiL8csCpTqXWUbGLR4I7i+uVRVbxBBa63EcX99Rjuw=";
```
