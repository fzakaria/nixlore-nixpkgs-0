From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qtile{,extra}: disable auto-update
Date: Tue, 20 Jan 2026 00:15:31 +0000
Message-ID: <481787.rc2706365508@nixpkgs.nixlore.dev>
In-Reply-To: <481787.rc2706343832@nixpkgs.nixlore.dev>
References: <481787@nixpkgs.nixlore.dev> <481787.rc2706343832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481787#discussion_r2706365508
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -25,6 +25,8 @@
>  buildPythonPackage rec {
>    pname = "qtile-extras";
>    version = "0.34.1";
> +  # nixpkgs-update: no auto update
> +  # should be updated alongside with `qtile-extras`

Whoops copy pasted gone wrong, you caught me!
