From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.liblp: init at 1.0.2
Date: Tue, 12 Aug 2025 22:31:21 +0000
Message-ID: <433030.rc2271444708@nixpkgs.nixlore.dev>
In-Reply-To: <433030.patch.0b7c1f63cfde@nixpkgs.nixlore.dev>
References: <433030@nixpkgs.nixlore.dev> <433030.patch.0b7c1f63cfde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433030#discussion_r2271444708
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/liblp/default.nix b/pkgs/development/python-modules/liblp/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
  # Module has no tests
  doCheck = false;
```

and add `pythonImportsCheck` please.
