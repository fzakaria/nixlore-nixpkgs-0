From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Thu, 06 Nov 2025 06:26:59 +0000
Message-ID: <458786.rc2497639843@nixpkgs.nixlore.dev>
In-Reply-To: <458786.rc2496382012@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.rc2496382012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2497639843
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12737,8 +12737,6 @@ self: super: with self; {
>  
>    pybind11-abseil = callPackage ../development/python-modules/pybind11-abseil { };
>  
> -  pybind11-protobuf = callPackage ../development/python-modules/pybind11-protobuf { };
> -

This is in the python package set, not in toplevel.
