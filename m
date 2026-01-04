From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosmb: 0.4.13 -> 0.4.14
Date: Sun, 04 Jan 2026 23:54:50 +0000
Message-ID: <476987.rc2660019450@nixpkgs.nixlore.dev>
In-Reply-To: <476987.patch.5413c5af6704@nixpkgs.nixlore.dev>
References: <476987@nixpkgs.nixlore.dev> <476987.patch.5413c5af6704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476987#discussion_r2660019450
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosmb/default.nix b/pkgs/development/python-modules/aiosmb/default.nix
> @@ -10,7 +10,6 @@
>    prompt-toolkit,
>    pycryptodomex,
>    pythonOlder,
> -  setuptools,

Seems like this import is used, `build-system = [ setuptools ];`
