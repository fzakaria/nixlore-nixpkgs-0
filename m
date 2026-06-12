From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "litestar: 2.21.1 -> 2.23.0"
Date: Fri, 12 Jun 2026 10:24:19 +0000
Message-ID: <531004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531004
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#526578

broke `python3Packages.cross-web` and therefore `netbox` in combination with a update of `cross-web`. As the package is primarily used for this dependency chain, I think reverting is the best option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531004
base-commit: ac8a9daf3acf68ae5e259081204afa447b55f871
