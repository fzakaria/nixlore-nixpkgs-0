From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: 0.2.10 -> 0.2.11
Date: Wed, 17 Dec 2025 13:54:12 +0000
Message-ID: <471468.rc2627166145@nixpkgs.nixlore.dev>
In-Reply-To: <471468.rc2625140688@nixpkgs.nixlore.dev>
References: <471468@nixpkgs.nixlore.dev> <471468.rc2625140688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471468#discussion_r2627166145
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -7,29 +7,28 @@
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    buildInputs = [ pam ];
>  
>    postPatch = ''
> -    substituteInPlace build.rs \
> -      --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"

I've squashed your commits and added that ^^. Let me know what you think.
