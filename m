From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tau-hydrogen: drop
Date: Sun, 26 Apr 2026 10:34:18 +0000
Message-ID: <513636.rc3143346218@nixpkgs.nixlore.dev>
In-Reply-To: <513636.patch.177d8686f450@nixpkgs.nixlore.dev>
References: <513636@nixpkgs.nixlore.dev> <513636.patch.177d8686f450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513636#discussion_r3143346218
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1957,6 +1954,7 @@ mapAliases {
>    targetPlatform = warnAlias "'targetPlatform' has been renamed to/replaced by 'stdenv.targetPlatform'" stdenv.targetPlatform; # Converted to warning 2025-10-28
>    taro = throw "'taro' has been renamed to/replaced by 'taproot-assets'"; # Converted to throw 2025-10-27
>    taskwarrior = throw "'taskwarrior' has been renamed to/replaced by 'taskwarrior2'"; # Converted to throw 2025-10-27
> +  tau-hydrogen = throw "'tau-hydrogen' has been removed because it's unmaintained upstream.";

Still missing the added date comment
