From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:13:43 +0000
Message-ID: <458786.rc2518265975@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.ca31461fe1e2@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.ca31461fe1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518265975
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
> @@ -30,21 +32,76 @@ let
> [...]
>    # future upgrades *will* break the build.
> -  abseil-cpp = abseil-cpp_202407;
> -  protobuf = protobuf_29.override { inherit abseil-cpp; };
> -  python-protobuf = python3.pkgs.protobuf5.override { inherit protobuf; };
> -  pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { protobuf_29 = protobuf; };
> +  abseil-cpp' = abseil-cpp_202505;
> +  protobuf' = protobuf_31.override { abseil-cpp = abseil-cpp'; };
> +  python-protobuf' = python3.pkgs.protobuf5.override { protobuf = protobuf'; };

unspliced pkgs detected
