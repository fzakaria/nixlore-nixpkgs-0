From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dash-ag-grid: init at 35.2.0, python3Packages.findus: init at 1.14.1
Date: Thu, 25 Sep 2025 15:44:58 +0000
Message-ID: <445979.rc2379601038@nixpkgs.nixlore.dev>
In-Reply-To: <445979.rc2378678959@nixpkgs.nixlore.dev>
References: <445979@nixpkgs.nixlore.dev> <445979.rc2378678959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445979#discussion_r2379601038
X-GitHub-Login: felbinger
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

Weirdly it does work with pypi src, nur sure why yet...
