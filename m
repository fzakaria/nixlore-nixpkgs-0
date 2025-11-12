From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:32:01 +0000
Message-ID: <458786.rc2518328406@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518328406
X-GitHub-Login: SomeoneSerge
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

Judging by which `callPackage` is used, these must be <del>`pkgs.{cmake,meson}`, so `nativeBuildInputs`</del>

EDIT: Ach no, they're `inherit`ed as well...

https://old.reddit.com/r/subway/comments/11jfzp8/holes_for_trash_and_recycling_go_into_the_same/
