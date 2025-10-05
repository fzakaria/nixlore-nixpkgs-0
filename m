From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rendercanvas: init at 2.2.1, python3Packages.wgpu-py: 0.23.0 -> 0.25.0
Date: Sun, 05 Oct 2025 14:41:18 +0000
Message-ID: <448620.rc2404516135@nixpkgs.nixlore.dev>
In-Reply-To: <448620.rc2404297956@nixpkgs.nixlore.dev>
References: <448620@nixpkgs.nixlore.dev> <448620.rc2404297956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448620#discussion_r2404516135
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    (wgpu-py.overrideAttrs { doInstallCheck = false; })
> +  ];
> +
> +  # flaky timing and / or interrupt based tests
> +  disabledTests = [ "test_offscreen_event_loop" ];
> +  disabledTestPaths = [ "tests/test_loop.py" ];
> +
> +  pythonImportsCheck = [ "rendercanvas" ];

o.o that's what I get for not initting new packages for a long time
