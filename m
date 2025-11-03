From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_48_=E2=86=92_49?=
Date: Mon, 03 Nov 2025 02:28:42 +0000
Message-ID: <440720.c3478708765@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720#issuecomment-3478708765
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have resolved the blocking issue by hardcoding greeter users rather than trying to figure out how to make systemd-userdb work, GDM now starts fine.

All pre-installed apps appear to launch.

It is not the most up to date version and there are still some [minor tasks](https://github.com/orgs/NixOS/projects/101) but that can be done on master.

Rebased and updated glib (untested other than that it itself builds) ~~to fix https://github.com/NixOS/nixpkgs/issues/457619~~.

The eval failure seems to come from base branch.

--- bobby285271: #457619 is already fixed on master via 2.84.4?
