From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wyoming-openwakeword: 1.10.0 -> 2.0.0
Date: Fri, 17 Oct 2025 19:21:09 +0000
Message-ID: <452714.rc2441007741@nixpkgs.nixlore.dev>
In-Reply-To: <452714.rc2440704759@nixpkgs.nixlore.dev>
References: <452714@nixpkgs.nixlore.dev> <452714.rc2440704759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452714#discussion_r2441007741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyopen-wakeword/default.nix b/pkgs/development/python-modules/pyopen-wakeword/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "rhasspy";
> +    repo = "pyopen-wakeword";
> +    tag = "v${version}";
> +    hash = "sha256-LJ0pHP4nsTx3GPuWUwOwNuXR9tUKABqSHnLSvMlfm1Y=";
> +  };
> +
> +  postPatch = ''
> +    python ./script/copy_lib

Yeah, breaks with cross.

        > Running phase: patchPhase
        > /nix/store/q0hnxwsrf1a21qyzijq9jywnb79j165x-stdenv-linux/setup: line 259: /nix/store/v92l5j7izhl03qfmg7grhm7dr3kmbv6d-python3-aarch64-unknown-linux-gnu-3.13.7/bin/python3.13: cannot execute binary file: Exec format error
