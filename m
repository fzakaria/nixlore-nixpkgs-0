From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Mon, 08 Dec 2025 18:07:26 +0000
Message-ID: <456511.rc2599610358@nixpkgs.nixlore.dev>
In-Reply-To: <456511.rc2599591505@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.rc2599591505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2599610358
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
> @@ -38,6 +42,11 @@ buildPythonPackage rec {
>      dbus-fast

The `python3Packages.dbus-fast` package exists on darwin and builds fine.

Same applies to the `dbus` package which exists on darwin and builds fine.
