From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetch{url,zip}: use basename of URL without the query string as the default derivation name
Date: Tue, 17 Mar 2026 23:26:27 +0000
Message-ID: <500862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500862
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intuitive because the query string makes the filename extension incorrect. Practically, it sometimes avoids using the `extension` argument of `fetchzip`. Example:

https://github.com/NixOS/nixpkgs/blob/4e5dce42b48cb560bfc4dc55a243ee5ab0dbd719/pkgs/by-name/ce/celeste-classic/package.nix#L19-L25

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500862
