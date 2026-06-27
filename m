From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.34.0 -> 10.34.4
Date: Sat, 27 Jun 2026 10:23:07 +0000
Message-ID: <525381.rc3485837047@nixpkgs.nixlore.dev>
In-Reply-To: <525381.rc3485058440@nixpkgs.nixlore.dev>
References: <525381@nixpkgs.nixlore.dev> <525381.rc3485058440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525381#discussion_r3485837047
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -21,10 +21,16 @@ let
>        version = "10.29.2";
>        hash = "sha256-hAL2daH0zJ1PJ7v6s1wtSi4dfrATHfA9rQlhnoZnTQw=";
>      };
> -    "10" = {
> +    # 10.34.1 made a breaking change that causes
> +    # ERR_PNPM_MISSING_TARBALL_INTEGRITY error for some packages.
> +    "10_34_0" = {

I've added the relevant ones I found in https://github.com/NixOS/nixpkgs/issues/535579, let me know which I missed if any.

I'll check if any of the dependants can move on to latest `pnpm_10`.
