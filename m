From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Fri, 12 Sep 2025 13:30:34 +0000
Message-ID: <441688.rc2344274388@nixpkgs.nixlore.dev>
In-Reply-To: <441688.rc2337360155@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev> <441688.rc2337360155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#discussion_r2344274388
X-GitHub-Login: DESPsyched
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

Huh, I'm surprised we don't already have `test-dependencies` when the migration to `dependencies` and other attributes happened.
