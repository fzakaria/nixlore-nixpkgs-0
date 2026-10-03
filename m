From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] subtitleedit: re-add at 5.2.0
Date: Sat, 03 Oct 2026 22:37:51 +0000
Message-ID: <568903.rc4175202838@nixpkgs.nixlore.dev>
In-Reply-To: <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
References: <568903@nixpkgs.nixlore.dev> <568903.patch.a86af52213fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568903#discussion_r4175202838
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subtitleedit/package.nix b/pkgs/by-name/su/subtitleedit/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      name = finalAttrs.pname;
> +      desktopName = "Subtitle Edit";
> +      exec = "SubtitleEdit";
> +      icon = "subtitleedit";
> +      comment = "Subtitle editor";
> +      categories = [ "AudioVideo" ];
> +    })
> +  ];

just use the upstream desktop file `installer/flatpak/dk.nikse.subtitleedit.desktop` and make sure the icon/wmclass are properly associated so we dont have to keep this in sync ourselves.
