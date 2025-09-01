From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVars: work around content-addressed output path shenanigans
Date: Mon, 01 Sep 2025 12:59:16 +0000
Message-ID: <439003.rc2313898011@nixpkgs.nixlore.dev>
In-Reply-To: <439003.patch.6f665a1dab40@nixpkgs.nixlore.dev>
References: <439003@nixpkgs.nixlore.dev> <439003.patch.6f665a1dab40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439003#discussion_r2313898011
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
> @@ -82,6 +82,25 @@ let
>      preferLocalBuild = true;
>      allowSubstitutes = false;
>  
> +    # Due to NixOS/nix#12361 the placeholder paths of content-addressed derivations

This meta-issue doesn't actually explain the behavior here described. Is there a more specific issue?
