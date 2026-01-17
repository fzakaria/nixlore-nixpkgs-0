From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcad: fix icon attribute in desktop file for proper display
Date: Sat, 17 Jan 2026 04:31:52 +0000
Message-ID: <480678.rc2700628088@nixpkgs.nixlore.dev>
In-Reply-To: <480678.rc2698807327@nixpkgs.nixlore.dev>
References: <480678@nixpkgs.nixlore.dev> <480678.rc2698807327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480678#discussion_r2700628088
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix

Good call! I originally used a patch as a test, but I'll adjust this part: after installing qcad.desktop to $out/share/applications, I'll add a substituteInPlace here to directly fix the Icon field (no patch needed anymore). This is more straightforward.
