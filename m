From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 14:20:19 +0000
Message-ID: <475183.rc2655468299@nixpkgs.nixlore.dev>
In-Reply-To: <475183.rc2655305961@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.rc2655305961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655468299
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    version
> +    buildNumber
> +    wmClass
> +    product
> +    productShort
> +    libdbm
> +    fsnotifier
> +    ;

Thanks! I'll keep this and your other comments (notably [this one](https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655348886)) in mind and open a follow-up PR to optimize this further, including switching to lib.extendMkDerivation!
