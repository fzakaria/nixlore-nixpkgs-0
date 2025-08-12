From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamma-launcher: init at 2.5
Date: Tue, 12 Aug 2025 13:08:05 +0000
Message-ID: <430510.rc2269791380@nixpkgs.nixlore.dev>
In-Reply-To: <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
References: <430510@nixpkgs.nixlore.dev> <430510.patch.f8acacb9ad37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430510#discussion_r2269791380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "gamma-launcher";
> +  version = "2.5";
> +  pyproject = true;
> +
> +  disabled = python3Packages.pythonOlder "3.10";
> +

```suggestion
```
that will never become true in the future
