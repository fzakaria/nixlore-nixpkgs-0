From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subliminal: fix build, python3Packages.knowit: init at 0.5.11
Date: Fri, 29 Aug 2025 23:32:18 +0000
Message-ID: <437373.rc2311668866@nixpkgs.nixlore.dev>
In-Reply-To: <437373.patch.272467ba0427@nixpkgs.nixlore.dev>
References: <437373@nixpkgs.nixlore.dev> <437373.patch.272467ba0427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437373#discussion_r2311668866
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  pythonImportsCheck = [
> +    "knowit"
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/ratoaq2/knowit/releases/tag/0.5.11";

```suggestion
    changelog = "https://github.com/ratoaq2/knowit/releases/tag/${src.tag}";
```
Sorry, my bad.
