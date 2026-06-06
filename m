From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xneur: drop
Date: Sat, 06 Jun 2026 15:35:31 +0000
Message-ID: <528750.rc3367712326@nixpkgs.nixlore.dev>
In-Reply-To: <528750.patch.959ab72a8f09@nixpkgs.nixlore.dev>
References: <528750@nixpkgs.nixlore.dev> <528750.patch.959ab72a8f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528750#discussion_r3367712326
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2397,6 +2397,7 @@ mapAliases {
>    xloadimage = throw "'xloadimage' has been removed as it was unmaintained upstream"; # Added 2026-05-05
>    xmlada = throw "'xmlada' has been renamed to/replaced by 'gnatPackages.xmlada'"; # Converted to throw 2025-10-27
>    xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
> +  xneur = throw "'xneur' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-05-06

```suggestion
  xneur = throw "'xneur' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
```
