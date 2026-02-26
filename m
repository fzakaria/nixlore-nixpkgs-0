From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.myenergi: init at 0.1.14
Date: Thu, 26 Feb 2026 23:39:45 +0000
Message-ID: <476576.rc2861822833@nixpkgs.nixlore.dev>
In-Reply-To: <476576.patch.e8957896b8ad@nixpkgs.nixlore.dev>
References: <476576@nixpkgs.nixlore.dev> <476576.patch.e8957896b8ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476576#discussion_r2861822833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myenergi/default.nix b/pkgs/development/python-modules/myenergi/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "0.2.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "CJNE";
> +    repo = "pymyenergi";
> +    rev = "${version}";
> +    sha256 = "sha256-nWeaL54a0Eu4Rv6zhNcCA++ypMQfrUdYLuOAMSUq9H0=";

```suggestion
    hash = "sha256-nWeaL54a0Eu4Rv6zhNcCA++ypMQfrUdYLuOAMSUq9H0=";
```
