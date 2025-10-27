From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chipwhisperer: init at 5.7.0
Date: Mon, 27 Oct 2025 21:40:09 +0000
Message-ID: <454070.rc2467152287@nixpkgs.nixlore.dev>
In-Reply-To: <454070.rc2462667337@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev> <454070.rc2462667337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070#discussion_r2467152287
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chipwhisperer/default.nix b/pkgs/development/python-modules/chipwhisperer/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    # Error: "Could not find ChipWhisperer. Is it connected?"
> +    # See: https://chipwhisperer.readthedocs.io/en/latest/contributing.html#unit-tests
> +    "tests/test_api.py"
> +  ];
> +
> +  disabledTests = [ "TestCPA" ]; # Tries to open a tutorial project
> +
> +  meta = with lib; {

https://github.com/NixOS/nixpkgs/issues/208242
