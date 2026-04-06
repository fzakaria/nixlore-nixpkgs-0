From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 9.0.8 -> 10.0.0
Date: Mon, 06 Apr 2026 18:48:31 +0000
Message-ID: <502580.c4194303969@nixpkgs.nixlore.dev>
In-Reply-To: <502580@nixpkgs.nixlore.dev>
References: <502580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502580#issuecomment-4194303969
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is anyone else getting issues with KiCAD detecting the built-in libraries after this update? On the new version flow I get
https://github.com/user-attachments/assets/899bb9b8-caab-4863-a083-0dce288c1da0

It seems like KiCAD looks in `kicad-base` in the store instead of `KICAD10_SYMBOL_DIR`. Replacing it manually seems to work, though (with `/nix/store/<hash>-kicad-symbols-dc72a48466/share/kicad/template/sym-lib-table`, and the associated one for footprints, both with the type of `Table`)
