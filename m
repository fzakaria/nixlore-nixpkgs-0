From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fints: 4.2.4 -> 5.0.0
Date: Sun, 18 Jan 2026 15:33:24 +0000
Message-ID: <478074.rc2702508459@nixpkgs.nixlore.dev>
In-Reply-To: <478074.rc2672559119@nixpkgs.nixlore.dev>
References: <478074@nixpkgs.nixlore.dev> <478074.rc2672559119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478074#discussion_r2702508459
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fints/default.nix b/pkgs/development/python-modules/fints/default.nix
> @@ -13,17 +14,15 @@
> [...]
>    disabled = pythonOlder "3.9";
>  
> -  src = fetchFromGitHub {
> -    owner = "raphaelm";
> -    repo = "python-fints";
> -    tag = "v${version}";
> -    hash = "sha256-la5vpWBoZ7hZsAyjjCqHpFfOykDVosI/S9amox1dmzY=";
> +  src = fetchPypi {

Resolved in https://github.com/NixOS/nixpkgs/pull/478074/changes/37c3a511b7a0402b94d1714acb71a3113b8a5876#diff-ab58e9031b7f655f1bb54c501c63e1cfa89a6509de0b2c8c26bee9211b62ccc7R20-R25
