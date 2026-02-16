From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtklib-ex: add wrapGAppsHook3
Date: Mon, 16 Feb 2026 10:08:52 +0000
Message-ID: <484819.c3907576004@nixpkgs.nixlore.dev>
In-Reply-To: <484819@nixpkgs.nixlore.dev>
References: <484819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484819#issuecomment-3907576004
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything used to work with GNOME 48 and I'm pretty sure that the update to GNOME 49 broke it. To see the error, open any file chooser window, which seems to be GTK native. In `rtknavi_qt` for example, Click `Options`, then click `Load`. The program should now crash.
