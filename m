From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nccl4py: init at 0.3.0
Date: Sat, 08 Aug 2026 10:11:13 +0000
Message-ID: <550442.rc3740476763@nixpkgs.nixlore.dev>
In-Reply-To: <550442.rc3740452924@nixpkgs.nixlore.dev>
References: <550442@nixpkgs.nixlore.dev> <550442.rc3740452924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550442#discussion_r3740476763
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ++ lib.optionals (pythonOlder "3.13") [
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [
> +    "nccl"
> +    "nccl.bindings"
> +  ];

Applied.
