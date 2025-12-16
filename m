From: "fdinel" <fdinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kdenlive: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Tue, 16 Dec 2025 14:46:12 +0000
Message-ID: <469503.c3660920255@nixpkgs.nixlore.dev>
In-Reply-To: <469503@nixpkgs.nixlore.dev>
References: <469503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469503#issuecomment-3660920255
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qt6ct or something like `XDG_CURRENT_DESKTOP=xdgdesktopportal:$XDG_CURRENT_DESKTOP` is likely a better choice

Just tested setting XDG_CURRENT_DESKTOP, unfortunately not working for me, still crashes as before. Do I need something else for it to work?

Here's my env:
> $ export | grep XDG_CURRENT_DESKTOP
declare -x XDG_CURRENT_DESKTOP="xdgdesktopportal:GNOME"

Is [this](https://github.com/trialuser02/qt6ct) the qt6ct you're talking about? Appears archived on Github...?
