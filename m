From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_gnomeExtensions.paperwm_v50.0.1_=E2=86=92_v?= =?utf-8?q?51.0.0?=
Date: Fri, 13 Nov 2026 19:33:50 +0000
Message-ID: <587794.c6862921896@nixpkgs.nixlore.dev>
In-Reply-To: <587794@nixpkgs.nixlore.dev>
References: <587794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587794#issuecomment-6862921896
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like version 51 was rejected / requires changes to be accepted at extensions.gnome.org: https://github.com/paperwm/PaperWM/issues/1201#issuecomment-6431660680, but PaperWM didn't follow up on that.

In that case, someone will need to manually package the extension, see `pkgs/desktops/gnome/extensions/manuallyPackaged.nix`.
