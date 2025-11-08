From: "transcaffeine" <transcaffeine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] swh: unbreak
Date: Sat, 08 Nov 2025 11:46:29 +0000
Message-ID: <458890.rc2506870680@nixpkgs.nixlore.dev>
In-Reply-To: <458890.patch.d83390db7e15@nixpkgs.nixlore.dev>
References: <458890@nixpkgs.nixlore.dev> <458890.patch.d83390db7e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458890#discussion_r2506870680
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
> @@ -69,6 +69,8 @@ buildPythonPackage rec {
>      tenacity
>    ];
>  
> +  pythonRelaxDeps = [ "click" ];

Could be removed when https://github.com/NixOS/nixpkgs/pull/454434 is merged
