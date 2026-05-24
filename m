From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrent7z: remove
Date: Sun, 24 May 2026 15:28:20 +0000
Message-ID: <516566.rc3294878490@nixpkgs.nixlore.dev>
In-Reply-To: <516566.patch.743b5ec421e3@nixpkgs.nixlore.dev>
References: <516566@nixpkgs.nixlore.dev> <516566.patch.743b5ec421e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516566#discussion_r3294878490
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2048,6 +2048,7 @@ mapAliases {
>    tomcat_connectors = throw "'tomcat_connectors' has been renamed to/replaced by 'apacheHttpdPackages.mod_jk'"; # Converted to throw 2025-10-27
>    tooling-language-server = deputy; # Added 2025-06-22
>    tor-browser-bundle-bin = throw "'tor-browser-bundle-bin' has been renamed to/replaced by 'tor-browser'"; # Converted to throw 2025-10-27
> +  torrent7z = throw "torrent7z is unmaintained and used a p7zip version from 2009. Consider using p7zip with the arguments to remove entropy instead" # added 2026-05-09

```suggestion
  torrent7z = throw "torrent7z is unmaintained and used a p7zip version from 2009. Consider using p7zip with the arguments to remove entropy instead"; # added 2026-05-09
```

Also, please fetch then rebase on the current master as there appears to be a merge conflict.
