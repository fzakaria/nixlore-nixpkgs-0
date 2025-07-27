From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flux-local: init at 7.7.0
Date: Sun, 27 Jul 2025 14:47:55 +0000
Message-ID: <428662.rc2234017132@nixpkgs.nixlore.dev>
In-Reply-To: <428662.patch.93424c829e1f@nixpkgs.nixlore.dev>
References: <428662@nixpkgs.nixlore.dev> <428662.patch.93424c829e1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428662#discussion_r2234017132
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-local/package.nix b/pkgs/by-name/fl/flux-local/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +python3Packages.buildPythonPackage rec {
> +  pname = "flux-local";
> +  version = "7.7.0";
> +  pyproject = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/allenporter/flux-local";
> +    rev = version;

```suggestion
    tag = version;
```
