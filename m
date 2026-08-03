From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sawfish,rep-gtk: drop
Date: Mon, 03 Aug 2026 16:00:17 +0000
Message-ID: <548841.rc3705622806@nixpkgs.nixlore.dev>
In-Reply-To: <548841.patch.29bcd27d63ae@nixpkgs.nixlore.dev>
References: <548841@nixpkgs.nixlore.dev> <548841.patch.29bcd27d63ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548841#discussion_r3705622806
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2133,6 +2134,7 @@ mapAliases {
>    rymcast = throw "'rymcast' has been removed because it depended on the removed webkitgtk_4_0 and has been marked broken since October 2025"; # Added 2026-06-26
>    ryujinx = throw "'ryujinx' has been replaced by 'ryubing' as the new upstream"; # Added 2025-07-30
>    ryujinx-greemdev = throw "'ryujinx-greemdev' has been renamed to/replaced by 'ryubing'"; # Converted to throw 2025-10-27
> +  sawfish = throw "'sawfish' has been removed as it depended on the deprecated GTK engine."; # Added 2026-08-03

nit: missed the 2 here I think
```suggestion
  sawfish = throw "'sawfish' has been removed as it depended on the deprecated GTK2 engine."; # Added 2026-08-03
```
