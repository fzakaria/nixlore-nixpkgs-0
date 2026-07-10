From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioptdevices: init at 2026.7.1
Date: Fri, 10 Jul 2026 06:33:03 +0000
Message-ID: <529027.rc3556846113@nixpkgs.nixlore.dev>
In-Reply-To: <529027.rc3406061123@nixpkgs.nixlore.dev>
References: <529027@nixpkgs.nixlore.dev> <529027.rc3406061123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529027#discussion_r3556846113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "aioptdevices";
> +    tag = "v2026.03.2";
> +    hash = "sha256-nsGolkZFQsDrQPG+xcNvtyY9ZWuY/0I3/M+spxAVJJc=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail ", 'Cython>=3.0.2', 'versioningit'" "" \

Maybe link to an upstream PR that removes it?
