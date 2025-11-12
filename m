From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:23:08 +0000
Message-ID: <458786.rc2518295285@nixpkgs.nixlore.dev>
In-Reply-To: <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.patch.08ce3cc37760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518295285
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix b/pkgs/by-name/or/or-tools/pybind11-2.13.6.nix
> @@ -0,0 +1,131 @@
> [...]
> +  libxcrypt,
> +  makeSetupHook,
> +}:
> +let
> +  setupHook = makeSetupHook {
> +    name = "pybind11-setup-hook";
> +    substitutions = {
> +      out = placeholder "out";

Unused, I think
