From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Mon, 03 Nov 2025 05:09:03 +0000
Message-ID: <440720.c3478925159@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3478925159
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've built `nixosTests.{budgie,cinnamon,gnome-flashback,mate,pantheon,xfce}` before the last force-push (with some cmake4 fixes picked from master) so I don't aware of blocking issues from the GNOME-adjacent desktop side.

- evolution needs reverting #457549.
- a rl-2511 release note will probably be nice.
- the gdm thing will likely become a problem again [in gnome-50](https://blogs.gnome.org/adrianvovk/2025/06/10/gnome-systemd-dependencies/) but I cannot come up with a fix either. 🙃 

(was tying this on a phone)

--- jtojnar: Added release notes and dropped the evolution patch.
