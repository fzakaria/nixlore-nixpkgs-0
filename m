From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvsneslib: 4.2.0 -> 4.8.0
Date: Sun, 06 Dec 2026 13:06:52 +0000
Message-ID: <596844.rc4816883936@nixpkgs.nixlore.dev>
In-Reply-To: <596844.patch.e35f38d76a7c@nixpkgs.nixlore.dev>
References: <596844@nixpkgs.nixlore.dev> <596844.patch.e35f38d76a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596844#discussion_r4816883936
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pv/pvsneslib/package.nix b/pkgs/by-name/pv/pvsneslib/package.nix
> @@ -3,79 +3,71 @@
> [...]
> +    hash = "sha256-buk4U/h65tnIl0obEXz6E8iS8CuEsX6+IGKZHRb7YyQ=";
>      fetchSubmodules = true;
>    };
>  
>    nativeBuildInputs = [
> -    gcc
>      cmake
> +    which

`which` is unused.
