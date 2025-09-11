From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Thu, 11 Sep 2025 17:54:38 +0000
Message-ID: <441688.rc2341929777@nixpkgs.nixlore.dev>
In-Reply-To: <441688.rc2337360155@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev> <441688.rc2337360155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#discussion_r2341929777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest-mock
> +    pytest-timeout
> +    pytestCheckHook
> +  ];
> +  checkInputs = [
> +    crc32c
> +  ];

They're the same for Python packages.
