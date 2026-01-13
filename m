From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcp-nixos: 1.0.3 -> 2.1.0; python3Packages.pydocket: add missing dependency
Date: Tue, 13 Jan 2026 13:15:48 +0000
Message-ID: <479651.rc2686390532@nixpkgs.nixlore.dev>
In-Reply-To: <479651.rc2686278234@nixpkgs.nixlore.dev>
References: <479651@nixpkgs.nixlore.dev> <479651.rc2686278234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479651#discussion_r2686390532
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydocket/default.nix b/pkgs/development/python-modules/pydocket/default.nix
> @@ -60,6 +60,7 @@ buildPythonPackage (finalAttrs: {
>      typer
>      typing-extensions
>    ]
> +  ++ fakeredis.optional-dependencies.lua
>    ++ py-key-value-aio.optional-dependencies.memory;

Added
