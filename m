From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Sat, 26 Sep 2026 11:38:46 +0000
Message-ID: <439003.rc4111257621@nixpkgs.nixlore.dev>
In-Reply-To: <439003.patch.6f665a1dab40@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev> <439003.patch.6f665a1dab40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#discussion_r4111257621
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
> @@ -82,6 +82,25 @@ let
>      preferLocalBuild = true;
>      allowSubstitutes = false;
>  
> +    # Due to NixOS/nix#12361 the placeholder paths of content-addressed derivations

https://github.com/NixOS/nix/issues/12361
