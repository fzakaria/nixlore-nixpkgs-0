From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.paddlepaddle: 3.0.0 -> 3.2.0
Date: Sun, 14 Dec 2025 18:19:34 +0000
Message-ID: <456329.rc2617379522@nixpkgs.nixlore.dev>
In-Reply-To: <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev> <456329.patch.9e97bd0ee61b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329#discussion_r2617379522
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
> @@ -120,7 +137,6 @@ buildPythonPackage {
>      ]
>      ++ lib.optionals (!cudaSupport) [
>        "aarch64-linux"
> -      "x86_64-darwin"

Not supported or just broken? If broken please use meta.broken.
