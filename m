From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdePackages.extra-cmake-modules: support all platforms
Date: Mon, 11 May 2026 09:29:18 +0000
Message-ID: <518987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518987
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ECM is a pure CMake macro collection. The KF5-era package had
platforms.all; restore it so non-KDE consumers like turbo-unwrapped
keep evaluating on Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518987
base-commit: 76c01709c1e9de127d2e875759ddaa098ae0720d
