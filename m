From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gamdl: init at 3.8.4
Date: Tue, 12 Aug 2025 03:43:32 +0000
Message-ID: <432872.rc2268503755@nixpkgs.nixlore.dev>
In-Reply-To: <432872.patch.3465d8deba59@nixpkgs.nixlore.dev>
References: <432872@nixpkgs.nixlore.dev> <432872.patch.3465d8deba59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432872#discussion_r2268503755
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymp4/default.nix b/pkgs/development/python-modules/pymp4/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  propagatedBuildInputs = [ construct ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  doCheck = false;

pymp4 has tests:

https://github.com/beardypig/pymp4/tree/master/tests
