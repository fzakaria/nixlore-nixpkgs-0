From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.impit: init at 0.7.1
Date: Tue, 14 Oct 2025 15:54:50 +0000
Message-ID: <451542.rc2429683744@nixpkgs.nixlore.dev>
In-Reply-To: <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
References: <451542@nixpkgs.nixlore.dev> <451542.patch.1f3ae303363f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451542#discussion_r2429683744
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impit/default.nix b/pkgs/development/python-modules/impit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    cargo
> +    rustc
> +    perl
> +  ];
> +
> +  pythonImportsCheck = [ "impit" ];
> +
> +  # nativeCheckInputs = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
Disable failing tests instead and add a comment with the reason. See https://nixos.org/manual/nixpkgs/stable/#using-pytestcheckhook
