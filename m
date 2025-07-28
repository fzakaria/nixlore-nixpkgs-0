From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: convert to pyproject = true
Date: Mon, 28 Jul 2025 14:53:59 +0000
Message-ID: <428911.rc2236824364@nixpkgs.nixlore.dev>
In-Reply-To: <428911.rc2236189589@nixpkgs.nixlore.dev>
References: <428911@nixpkgs.nixlore.dev> <428911.rc2236189589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428911#discussion_r2236824364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
> @@ -135,6 +135,8 @@ python.pkgs.buildPythonApplication rec {
>      installShellFiles
>    ];
>  
> +  build-system = with python.pkgs; [ setuptools ];

That's the python from line 84 that is also used like this in other parts of the file. We don't have a python3Packages here per say.
