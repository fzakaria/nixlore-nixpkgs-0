From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.adbc-driver-manager: init at 1.11.0
Date: Sun, 05 Jul 2026 09:48:07 +0000
Message-ID: <534632.rc3524649092@nixpkgs.nixlore.dev>
In-Reply-To: <534632.patch.afb9cd82ef49@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev> <534632.patch.afb9cd82ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632#discussion_r3524649092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-adbc/package.nix b/pkgs/by-name/ar/arrow-adbc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "arrow-adbc";
> +    tag = "apache-arrow-adbc-${finalAttrs.version}";
> +    hash = "sha256-33JUx4ZI+BHIZMvlCO43mjU34zShJZGQpAkqRrvgl2w=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-33JUx4ZI+BHIZMvlCO43mjU34zShJZGQpAkqRrvgl2w=";
```
Usually, we prefer having `fetchSubmodules` above `hash`  as it impacts the latter.
