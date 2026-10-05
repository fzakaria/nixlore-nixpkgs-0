From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Mon, 05 Oct 2026 00:49:32 +0000
Message-ID: <567404.rc4179996168@nixpkgs.nixlore.dev>
In-Reply-To: <567404.rc4126811996@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev> <567404.rc4126811996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404#discussion_r4179996168
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
> @@ -0,0 +1,15 @@
> +{
> +  git,
> +  stdenv,
> +  curl,
> +  curlMinimal,
> +}:

This is a long-standing issue with `pkgs/by-name`. I know that @wolfgangwalther had a PR he ended up abandoning which would "cascade" things down to the inner derivations on an `.override` call. There is likely a top-level fix to be had. I think living with this defect, or bloody-mindedly copying the relevant parameters, might be the best course of action.
