From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] globus-cli: init at 3.36.0
Date: Thu, 04 Sep 2025 18:22:51 +0000
Message-ID: <440141.rc2323078676@nixpkgs.nixlore.dev>
In-Reply-To: <440141.patch.b102c5b9af71@nixpkgs.nixlore.dev>
References: <440141@nixpkgs.nixlore.dev> <440141.patch.b102c5b9af71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440141#discussion_r2323078676
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "globus-cli";
> +  version = "3.36.0";
> +  pyproject = true;
> +
> +  disabled = python3Packages.pythonOlder "3.7";

```suggestion
```
not necessary, as all matching versions are long EOLed and removed from Nixpkgs
