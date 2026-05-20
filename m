From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.{orgmode, telescope-nvim}: Incomplete License information
Date: Wed, 20 May 2026 10:00:40 +0000
Message-ID: <522196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522196
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was one of the issue found during the making of #522003 

vimPlugins.{orgmode, telescope-nvim} return incomplete license information

Steps to reproduce:
1. clone nixpkgs
2. run `nix eval nixpkgs#vimPlugins.orgmode.meta.license` or `nix eval nixpkgs#vimPlugins.telescope-nvim.meta.license`
3. It returns `{"fullName":"MIT"}`. But it should return `{ deprecated = false; free = true; fullName = "MIT License"; licenseType = "simple"; redistributable = true; shortName = "mit"; spdxId = "MIT"; url = "https://spdx.org/licenses/MIT.html"; }`

It does seem really odd to me. As for the little that I searched, the override their license in the same way as all the other packages that work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/522196
