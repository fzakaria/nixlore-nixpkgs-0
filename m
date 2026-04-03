From: "ZZBaron" <ZZBaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cryptomator:_fix_GTK_file_chooser_drawing_failu?= =?utf-8?q?re_due_to_freetype_con=E2=80=A6?=
Date: Fri, 03 Apr 2026 02:27:43 +0000
Message-ID: <505932.c4181461920@nixpkgs.nixlore.dev>
In-Reply-To: <505932@nixpkgs.nixlore.dev>
References: <505932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505932#issuecomment-4181461920
X-GitHub-Login: ZZBaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how to reproduce the error you got. I tried following those steps while running cryptomator normally and while running it in a `nix-shell --pure`, but the only log I get when the file chooser opens is:
> 
> ```
> (java:2846829): Gtk-WARNING **: 21:59:50.150: Could not find the icon 'user-home-symbolic-ltr'. The 'hicolor' theme
> was not found either, perhaps you need to install it.
> You can get a copy from:
>         http://icon-theme.freedesktop.org/releases
> ```

hmm, when i do a `nix-shell --pure` I get the error still. I'm on the latest nixos-unstable.
