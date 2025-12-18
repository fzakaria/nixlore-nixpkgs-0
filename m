From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymoo: 0.6.1.5 -> 0.6.1.6
Date: Thu, 18 Dec 2025 23:21:56 +0000
Message-ID: <472178.rc2632981384@nixpkgs.nixlore.dev>
In-Reply-To: <472178.patch.e0931bb74bba@nixpkgs.nixlore.dev>
References: <472178@nixpkgs.nixlore.dev> <472178.patch.e0931bb74bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472178#discussion_r2632981384
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moocore/default.nix b/pkgs/development/python-modules/moocore/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    # Require downloading data from the internet
> +    "test_read_datasets_data"
> +  ];
> +
> +  meta = {
> +    description = "Core Mathematical Functions for Multi-Objective Optimization";
> +    homepage = "https://github.com/multi-objective/moocore/tree/main/python";
> +    license = lib.licenses.lgpl21Only;

lgpl21Plus? https://github.com/multi-objective/moocore/blob/204d1bef1f7db4f57f5d3bcf246b0ebe32f5b110/python/pyproject.toml#L21
