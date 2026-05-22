From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitfs: drop
Date: Fri, 22 May 2026 10:19:00 +0000
Message-ID: <522910.rc3287666418@nixpkgs.nixlore.dev>
In-Reply-To: <522910.patch.2f56cbaf8a45@nixpkgs.nixlore.dev>
References: <522910@nixpkgs.nixlore.dev> <522910.patch.2f56cbaf8a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522910#discussion_r3287666418
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -850,6 +850,7 @@ mapAliases {
>    gimp3-with-plugins = gimp-with-plugins; # Added 2025-10-03
>    gimp3Plugins = gimpPlugins; # Added 2025-10-03
>    gitAndTools = throw "gitAndTools has been removed, as the packages are now available at the top level"; # Converted to throw 2025-10-26
> +  gitfs = throw "'gitfs' has been removed, as it is unmaintained and broken upstream"; # Added 2026-05-21

```suggestion
  gitfs = throw "'gitfs' has been removed, as it is broken and unmaintained upstream"; # Added 2026-05-21
```

Nit: Is it broken upstream? What does that mean? Consider switching "broken" and "unmaintained" maybe.
