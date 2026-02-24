From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: add agy compatibility symlink
Date: Tue, 24 Feb 2026 16:10:20 +0000
Message-ID: <493629.rc2848131180@nixpkgs.nixlore.dev>
In-Reply-To: <493629.rc2847295151@nixpkgs.nixlore.dev>
References: <493629@nixpkgs.nixlore.dev> <493629.rc2847295151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493629#discussion_r2848131180
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -109,6 +109,12 @@ buildNpmPackage (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  postInstall = ''
> +    # Create the 'agy' symlink for compatibility with tools expecting that name

**gemini** and **agy** are two completely incompatible commands. Perhaps a small number of people who don't use antigravity at all will not be affected. I think that for most antigravity users, creating this kind of alias is unacceptable.

Additionally, I didn't see any suggestions symlink **gemini** into **agy** at
https://github.com/google-gemini/gemini-cli/issues/15553. Maybe you provide the wrong issue link?
