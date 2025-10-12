From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-gradient: init at 0.1.22
Date: Sun, 12 Oct 2025 07:12:45 +0000
Message-ID: <450062.rc2423375144@nixpkgs.nixlore.dev>
In-Reply-To: <450062.patch.4e6ee38270b4@nixpkgs.nixlore.dev>
References: <450062@nixpkgs.nixlore.dev> <450062.patch.4e6ee38270b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450062#discussion_r2423375144
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-gradient/default.nix b/pkgs/development/python-modules/langchain-gradient/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-JnKqGmvJ0dPttjS0Kgn/lPc8al4cwK3pOerx/ELfgCo=";
> +  };
> +
> +  pythonRemoveDeps = [ "c63a5cfe-b235-4fbe-8bbb-82a9e02a482a-python" ];
> +
> +  pythonRelaxDeps = [ "gradient" ];
> +
> +  build-system = [ poetry-core ];

Move below `src`.
