From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: remove broken package with no live upstream
Date: Fri, 22 May 2026 11:42:30 +0000
Message-ID: <522784.rc3288093423@nixpkgs.nixlore.dev>
In-Reply-To: <522784.patch.654a07279aea@nixpkgs.nixlore.dev>
References: <522784@nixpkgs.nixlore.dev> <522784.patch.654a07279aea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522784#discussion_r3288093423
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2080,6 +2080,7 @@ mapAliases {
>    tepl = throw "'tepl' has been renamed to/replaced by 'libgedit-tepl'"; # Converted to throw 2025-10-27
>    termbook = throw "'termbook' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
>    terminus-nerdfont = throw "'terminus-nerdfont' has been renamed to/replaced by 'nerd-fonts.terminess-ttf'"; # Converted to throw 2025-10-27
> +  termite = throw "Termite has had no upstream since May 7, 2021 and the patches adapting vte for termite are broken."; # Added 2026-05-22

```suggestion
  termite = throw "'termite' has been removed as it was broken and unmaintained upstream"; # Added 2026-05-22
```

The wording is just a suggestion, but the throw message should at least mention that the package was removed, otherwise it's unclear why we're throwing.
