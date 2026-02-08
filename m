From: "Jesin" <Jesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-settings-daemon, gnome-shell: crash on Handsfree Bluetooth connection
Date: Sun, 08 Feb 2026 02:16:37 +0000
Message-ID: <475202.c3865958985@nixpkgs.nixlore.dev>
In-Reply-To: <475202@nixpkgs.nixlore.dev>
References: <475202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475202#issuecomment-3865958985
X-GitHub-Login: Jesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vitaminace33 This bug was in libgnome-volume-control, and could therefore show up in anything that used that library, including gsd. It was already fixed upstream here: https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/merge_requests/31
That fix was already merged into nixpkgs, which is what this issue thread is about, which is why this issue is marked "closed". If you are still experiencing the bug on EndeavourOS, I think you will get the best results by informing the EndeavourOS community, perhaps via [their forum](https://forum.endeavouros.com/).
