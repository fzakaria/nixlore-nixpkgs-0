From: "yaaaarn" <yaaaarn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lyricspot: init at 2.0.0
Date: Sat, 30 May 2026 14:27:14 +0000
Message-ID: <523977.rc3328869057@nixpkgs.nixlore.dev>
In-Reply-To: <523977.rc3327314834@nixpkgs.nixlore.dev>
References: <523977@nixpkgs.nixlore.dev> <523977.rc3327314834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523977#discussion_r3328869057
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ly/lyricspot/package.nix b/pkgs/by-name/ly/lyricspot/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +        ]
> +      }
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/vlensys/lyricspot";
> +    description = "good old live synced lyrics in ur terminal!";
> +    license = lib.licenses.gpl3;

I think it's gpl3Only, because on the AUR, it's got GPL3 (https://aur.archlinux.org/packages/lyricspot).
I'll see if I can contact the developer and see what their take is...
