From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.otter-grader: init at 6.1.6; python3Packages.fica: init at 0.4.1
Date: Wed, 29 Apr 2026 21:21:13 +0000
Message-ID: <512278.rc3164242503@nixpkgs.nixlore.dev>
In-Reply-To: <512278.patch.72e2be4cfbba@nixpkgs.nixlore.dev>
References: <512278@nixpkgs.nixlore.dev> <512278.patch.72e2be4cfbba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512278#discussion_r3164242503
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/otter-grader/default.nix b/pkgs/development/python-modules/otter-grader/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  pythonRelaxDeps = [
> +    "fica"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "otter"
> +  ];
> +

Again,`pytestCheckHook` would be nice here.

See https://github.com/ucbds-infra/otter-grader/blob/v6.1.6/pyproject.toml#L73-L79
