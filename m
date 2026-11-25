From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwpe: init at 1.6.3
Date: Wed, 25 Nov 2026 13:21:15 +0000
Message-ID: <530667.rc4695498951@nixpkgs.nixlore.dev>
In-Reply-To: <530667.rc3641485663@nixpkgs.nixlore.dev>
References: <530667@nixpkgs.nixlore.dev> <530667.rc3641485663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530667#discussion_r4695498951
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xw/xwpe/package.nix b/pkgs/by-name/xw/xwpe/package.nix

Sorry for late reply. Checked the headers. Almost all files say "GNU General Public License, see the file COPYING" with no version (COPYING is GPL2 text). we_clip.c and we_clip.h says "version 2". No file contains "or later" wording. WeString.c is the same boilerplate, inherited from the original we_hfkt.c, so it probably not have separate license. Given no explicit "or later" I've changed the license to GPL2Only.
