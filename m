From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rare: move to by-name, modernize, adopt
Date: Sun, 12 Oct 2025 11:45:23 +0000
Message-ID: <451165.rc2423712137@nixpkgs.nixlore.dev>
In-Reply-To: <451165.rc2423207166@nixpkgs.nixlore.dev>
References: <451165@nixpkgs.nixlore.dev> <451165.rc2423207166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451165#discussion_r2423712137
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
> @@ -27,25 +20,27 @@ buildPythonApplication rec {
> [...]
>      orjson
>      pypresence
>      pyqt5
>      qtawesome
>      requests
>      typing-extensions
> -  ];
> +  ]);

Done, thank you!
