From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages.chickenEggs: update
Date: Mon, 28 Sep 2026 17:50:02 +0000
Message-ID: <550864.rc4125333987@nixpkgs.nixlore.dev>
In-Reply-To: <550864.rc4123451402@nixpkgs.nixlore.dev>
References: <550864@nixpkgs.nixlore.dev> <550864.rc4123451402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550864#discussion_r4125333987
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
> @@ -79,6 +94,13 @@ in
>    nutils = brokenOnDarwin;
>    tkgui = brokenOnDarwin;
>  
> +  # pdf-font.scm imports srfi-69, which is no longer a builtin unit in CHICKEN 6.
> +  pdf = broken;
> +  # depends on pdf, which is broken
> +  ggplot = broken;

No we don't. Good point. let me change it.
