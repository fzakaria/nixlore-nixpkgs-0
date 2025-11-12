From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:50:46 +0000
Message-ID: <458786.rc2518392524@nixpkgs.nixlore.dev>
In-Reply-To: <458786.rc2518328406@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.rc2518328406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518392524
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -0,0 +1,131 @@
> [...]
> +  };
> +
> +  # https://github.com/google/or-tools/commit/7f29b27840436e19b6530d5c7f23eeadd819bd3e
> +  patches = [ ./pybind11.patch ];
> +
> +  build-system = [
> +    cmake
> +    ninja

This is simply an old version from nixpkgs without any changes. We can do another round of cleanups in a followup.
