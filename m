From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.signalrcore: init at 1.0.2
Date: Wed, 08 Apr 2026 19:21:31 +0000
Message-ID: <507764.rc3053666046@nixpkgs.nixlore.dev>
In-Reply-To: <507764.rc3053460157@nixpkgs.nixlore.dev>
References: <507764@nixpkgs.nixlore.dev> <507764.rc3053460157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507764#discussion_r3053666046
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "test/integration/streamming/*"
> +    "test/integration/trace_test.py"
> +    "test/integration/transport_test.py"
> +  ];
> +
> +  pythonImportsCheck = [ "signalrcore" ];
> +
> +  passthru.updateScript = nix-update-script { };

It's the default for Python packages.
