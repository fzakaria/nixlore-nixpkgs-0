From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] rocmPackages: 7.2.3 -> 10.1.0
Date: Thu, 15 Oct 2026 04:52:54 +0000
Message-ID: <573885.rc4279136156@nixpkgs.nixlore.dev>
In-Reply-To: <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev> <573885.patch.f9b059f43ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885#discussion_r4279136156
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/amdsmi/default.nix b/pkgs/development/rocm-modules/amdsmi/default.nix
> @@ -6,62 +6,65 @@
> [...]
>  let
>    esmi_ib_src = fetchFromGitHub {
>      owner = "amd";
>      repo = "esmi_ib_library";
> -    tag = "esmi_pkg_ver-4.2";
> -    hash = "sha256-czF9ezkAO0PuDkXh8y639AcOZH+KVcWiXPX74H5W/nw=";
> +    # amdsmi 27 pins esmi commit d494a319 = tag esmi_pkg_ver-5.2.1.1
> +    tag = "esmi_pkg_ver-5.2.1.1";

Incorrect library reference. Upstream pins a commit. That's 2 now. You need to validate your referenced versions.
