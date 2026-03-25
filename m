From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.heatmiserneo: init at 3.2.2
Date: Wed, 25 Mar 2026 18:29:01 +0000
Message-ID: <440662.rc2990203909@nixpkgs.nixlore.dev>
In-Reply-To: <440662.patch.6c5e1dba2279@nixpkgs.nixlore.dev>
References: <440662@nixpkgs.nixlore.dev> <440662.patch.6c5e1dba2279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440662#discussion_r2990203909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neohubapi/default.nix b/pkgs/development/python-modules/neohubapi/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "neohubapi";
> +  version = "3.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitLab {
> +    owner = "neohubapi";
> +    repo = "neohubapi";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
