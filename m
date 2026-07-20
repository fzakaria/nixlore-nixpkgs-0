From: "carschandler" <carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: helix-unwrapped: HTML patch potentially causing bad format in application
Date: Mon, 20 Jul 2026 14:07:11 +0000
Message-ID: <543863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543863
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At:

https://github.com/NixOS/nixpkgs/blob/fd1462031fdee08f65fd0b4c6b64e22239a77870/pkgs/by-name/he/helix-unwrapped/package.nix#L38

I think this may be the cause of this issue:
https://github.com/helix-editor/helix/issues/15966#issuecomment-5020538567

@aciceri @danth @90-008

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543863
