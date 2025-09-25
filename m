From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dash-ag-grid: init at 35.2.0, python3Packages.findus: init at 1.14.1
Date: Thu, 25 Sep 2025 10:58:45 +0000
Message-ID: <445979.rc2378672320@nixpkgs.nixlore.dev>
In-Reply-To: <445979.patch.4ec5d07aa334@nixpkgs.nixlore.dev>
References: <445979@nixpkgs.nixlore.dev> <445979.patch.4ec5d07aa334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445979#discussion_r2378672320
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/findus/default.nix b/pkgs/development/python-modules/findus/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "findus" ];
> +
> +  meta = {
> +    description = "Python library to perform fault-injection attacks on microcontrollers";
> +    homepage = "https://github.com/MKesenheimer/fault-injection-library";
> +    changelog = "https://github.com/MKesenheimer/fault-injection-library/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/MKesenheimer/fault-injection-library/releases/tag/${src.tag}";
```
