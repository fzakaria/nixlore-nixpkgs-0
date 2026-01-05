From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Mon, 05 Jan 2026 22:43:16 +0000
Message-ID: <437306.rc2663004542@nixpkgs.nixlore.dev>
In-Reply-To: <437306.rc2662992836@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.rc2662992836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2663004542
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lsprotocol/2023.nix b/pkgs/development/python-modules/lsprotocol/2023.nix
> @@ -0,0 +1,70 @@
> [...]
> +    attrs
> +    cattrs
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  checkInputs = [
> +    importlib-resources

that is an older issue though. Blame on the 2025 version returns https://github.com/NixOS/nixpkgs/commit/b88ea168441ef4d6d5dfe6b1600c724e91df8eff, this was just copy-paste. Not much better, but hard to spot.
