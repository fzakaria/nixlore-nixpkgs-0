From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcad: fix icon attribute in desktop file for proper display
Date: Sat, 17 Jan 2026 04:32:39 +0000
Message-ID: <480678.rc2700628473@nixpkgs.nixlore.dev>
In-Reply-To: <480678.rc2698808148@nixpkgs.nixlore.dev>
References: <480678@nixpkgs.nixlore.dev> <480678.rc2698808148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480678#discussion_r2700628473
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix

You're right — that line (installing qcad_icon.png to pixmaps) is redundant, since we already install the SVG icon to the standard hicolor/scalable/apps path (which desktop environments prioritize). I'll remove this unnecessary install line in the updated PR.
