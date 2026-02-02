From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pytest-assume: init at 2.4.3
Date: Mon, 02 Feb 2026 01:42:26 +0000
Message-ID: <486120.rc2752246197@nixpkgs.nixlore.dev>
In-Reply-To: <486120.patch.65f2cd8984a9@nixpkgs.nixlore.dev>
References: <486120@nixpkgs.nixlore.dev> <486120.patch.65f2cd8984a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486120#discussion_r2752246197
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-assume/default.nix b/pkgs/development/python-modules/pytest-assume/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "pytest_assume" ];
> +
> +  meta = {
> +    description = "A pytest plugin that allows multiple failures per test";
> +    homepage = "https://github.com/astraw38/pytest-assume";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [  ];

Add yourself as maintainer as per guidelines for new packages.
