From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Mention more shell functions in `stdenv`
Date: Wed, 30 Sep 2026 10:27:00 +0000
Message-ID: <543787.rc4143568821@nixpkgs.nixlore.dev>
In-Reply-To: <543787.patch.5999a2060182@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev> <543787.patch.5999a2060182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#discussion_r4143568821
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -200,6 +200,11 @@ _logHook() {
>  # were added, stopping if any fails (returns a non-zero exit
>  # code). The hooks for <hookName> are the shell function or variable
>  # <hookName>, and the values of the shell array ‘<hookName>Hooks’.
> +#
> +# Documented in:
> +# - source: `doc/stdenv/stdenv.chapter.md`

This will be outdated soon-ish as we move the stuff around and rename files. 
At least reduce the amount of references. Maybe keep only the file path reference.
Since the URL depends on a lot of external factors. Same for the other comments below.
