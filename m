From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: convert to pyproject = true
Date: Mon, 28 Jul 2025 15:05:43 +0000
Message-ID: <428911.rc2236872773@nixpkgs.nixlore.dev>
In-Reply-To: <428911.rc2236189589@nixpkgs.nixlore.dev>
References: <428911@nixpkgs.nixlore.dev> <428911.rc2236189589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428911#discussion_r2236872773
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
> @@ -135,6 +135,8 @@ python.pkgs.buildPythonApplication rec {
>      installShellFiles
>    ];
>  
> +  build-system = with python.pkgs; [ setuptools ];

Perhaps it would be a good idea to use it? WDYT ?
