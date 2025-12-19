From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymoo: 0.6.1.5 -> 0.6.1.6
Date: Fri, 19 Dec 2025 08:53:56 +0000
Message-ID: <472178.rc2634248764@nixpkgs.nixlore.dev>
In-Reply-To: <472178.rc2632981384@nixpkgs.nixlore.dev>
References: <472178@nixpkgs.nixlore.dev> <472178.rc2632981384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472178#discussion_r2634248764
X-GitHub-Login: GaetanLepage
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

Indeed, fixed!
