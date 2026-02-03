From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Tue, 03 Feb 2026 08:34:38 +0000
Message-ID: <485301.rc2757880604@nixpkgs.nixlore.dev>
In-Reply-To: <485301.rc2757748502@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev> <485301.rc2757748502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#discussion_r2757880604
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  };
> +
> +  nativeCheckInputs = [
> +    pytest-benchmark
> +    pytest-cov-stub
> +    pytestCheckHook
> +  ]
> +  ++ (with finalAttrs.passthru.optional-dependencies; ply ++ las ++ ifc);

They are being used in the checkPhase by the pytest tests.
