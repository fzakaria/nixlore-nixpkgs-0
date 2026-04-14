From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] email-oauth2-proxy: init at 2025-10-04
Date: Tue, 14 Apr 2026 12:22:20 +0000
Message-ID: <499765.rc3079373766@nixpkgs.nixlore.dev>
In-Reply-To: <499765.patch.bf968291ba1b@nixpkgs.nixlore.dev>
References: <499765@nixpkgs.nixlore.dev> <499765.patch.bf968291ba1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499765#discussion_r3079373766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/email-oauth2-proxy/package.nix b/pkgs/by-name/em/email-oauth2-proxy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    tag = version;
> +    hash = "sha256-ZWacjTO+2xeZv8lwcU5tFYsF61p7hduPQB1iOCSdeS4=";
> +  };
> +
> +  pyproject = true;
> +
> +  build-system = [ python3Packages.setuptools ];
> +  dependencies = [

```suggestion
  version = "2025-10-04";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "simonrob";
    repo = "email-oauth2-proxy";
    tag = version;
    hash = "sha256-ZWacjTO+2xeZv8lwcU5tFYsF61p7hduPQB1iOCSdeS4=";
  };

  build-system = [ python3Packages.setuptools ];

  dependencies = [
```
nit
