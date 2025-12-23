From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Tue, 23 Dec 2025 01:04:16 +0000
Message-ID: <470774.rc2641633839@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.2ec9ec575951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641633839
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/update.py b/pkgs/applications/editors/jetbrains/source/update.py
> @@ -19,6 +27,38 @@ def ensure_is_list(x):
>      return x
>  
>  
> +def one_or_more(x):
> +    return x if isinstance(x, list) else [x]
> +
> +
> +# TODO: Code duplication to update_bin.py - eventually refactor or merge scripts

Can python import from a lose local file?

Maybe you could have a `update-utils.py` or `update-lib.py` to act as a library of reusable functions?

I agree, it's fine to leave this for another PR.
