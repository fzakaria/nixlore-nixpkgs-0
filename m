From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dash-ag-grid: init at 35.2.0, python3Packages.findus: init at 1.14.1
Date: Thu, 25 Sep 2025 11:00:32 +0000
Message-ID: <445979.rc2378678959@nixpkgs.nixlore.dev>
In-Reply-To: <445979.patch.f6b28dbe8bba@nixpkgs.nixlore.dev>
References: <445979@nixpkgs.nixlore.dev> <445979.patch.f6b28dbe8bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445979#discussion_r2378678959
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-ag-grid/default.nix b/pkgs/development/python-modules/dash-ag-grid/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    dash
> +  ];
> +
> +  # TODO not working
> +  #pythonImportsCheck = [ "dash_ag_grid" ];

What's the error message?
