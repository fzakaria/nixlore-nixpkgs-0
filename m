From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 05 Nov 2025 22:21:04 +0000
Message-ID: <458786.rc2496382012@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.003d9f75c478@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.003d9f75c478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2496382012
X-GitHub-Login: GaetanLepage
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

As you are removing this attribute, you should add an entry in `pkgs/top-level/aliases.nix`.
