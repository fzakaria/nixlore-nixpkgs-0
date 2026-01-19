From: "TorosFanny" <TorosFanny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qcad: fix icon display with substituteInPlace and clean up redundant code
Date: Mon, 19 Jan 2026 12:04:10 +0000
Message-ID: <480937.rc2704487249@nixpkgs.nixlore.dev>
In-Reply-To: <480937.rc2702345997@nixpkgs.nixlore.dev>
References: <480937@nixpkgs.nixlore.dev> <480937.rc2702345997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480937#discussion_r2704487249
X-GitHub-Login: TorosFanny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix

I understand the principle of aligning with upstream. The reason for this change is that the upstream Icon=org.qcad.QCAD value does not work in desktop environments (the icon file is installed as qcad.svg in the standard hicolor path), causing the icon to be missing. This change fixes a functional issue where the application icon fails to display, rather than a cosmetic change.
