From: "devinamar" <devinamar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: Desktops windows when saving or exporting fails to render in wayland
Date: Thu, 16 Apr 2026 20:39:05 +0000
Message-ID: <496155.c4263259029@nixpkgs.nixlore.dev>
In-Reply-To: <496155@nixpkgs.nixlore.dev>
References: <496155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496155#issuecomment-4263259029
X-GitHub-Login: devinamar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this on NixOS Stable (25.11) with GNOME/Wayland and NVIDIA (open drivers).

Wrapping `bitwig-studio` with `BITWIG_WAYLAND=1` and `GDK_BACKEND=wayland` via `symlinkJoin` + `wrapProgram` resolves the issue — save/export dialogs render and respond normally.
