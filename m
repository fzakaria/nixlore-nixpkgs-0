From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Fri, 12 Jun 2026 20:26:42 +0000
Message-ID: <529027.rc3406065816@nixpkgs.nixlore.dev>
In-Reply-To: <529027.rc3382127781@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev> <529027.rc3382127781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027#discussion_r3406065816
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pname = "aioptdevices";
> +  version = "2026.3.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ParemTech-Inc";
> +    repo = "aioptdevices";
> +    tag = "v2026.03.2";

It's fine if our version isn't exactly the same as on PyPI. Repology will treat these two as the same for example.
