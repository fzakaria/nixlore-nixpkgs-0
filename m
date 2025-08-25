From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reproducible builds: nondeterministic NT_GNU_BUILD_ID in qt/kde packages
Date: Mon, 25 Aug 2025 07:26:31 +0000
Message-ID: <436703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436703
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're seeing a number of Qt/KDE applications that are not reproducible, and where the only difference is in the `NT_GNU_BUILD_ID`.

/cc @NixOS/qt-kde

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436703
