From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sawfish,rep-gtk: drop
Date: Mon, 03 Aug 2026 18:40:13 +0000
Message-ID: <548841.rc3706787450@nixpkgs.nixlore.dev>
In-Reply-To: <548841.patch.29bcd27d63ae@nixpkgs.nixlore.dev>
References: <548841@nixpkgs.nixlore.dev> <548841.patch.29bcd27d63ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548841#discussion_r3706787450
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2086,6 +2084,7 @@ mapAliases {
>    reiserfsprogs = throw "'reiserfsprogs' has been removed as ReiserFS has not been actively maintained for many years."; # Added 2025-11-13
>    remodel = throw "'remodel' has been removed because it was unmaintained upstream, deprecated in favor of 'lune'"; # Added 2026-05-08
>    remotebox = throw "remotebox has been removed because it was unmaintained and broken for a long time"; # Added 2025-09-11
> +  rep-gtk = throw "'rep-gtk' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-08-33

just found another typo, sorry I didn't notice it earlier
```suggestion
  rep-gtk = throw "'rep-gtk' has been removed because it depended on the deprecated GTK2 engine."; # Added 2026-08-03
```
