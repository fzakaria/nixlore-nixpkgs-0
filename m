From: "demic" <59309595+demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proton-authenticator: init at 1.1.6 source-compiled package
Date: Thu, 18 Jun 2026 13:29:04 +0000
Message-ID: <532981.patch.3b4f7595b9b8@nixpkgs.nixlore.dev>
In-Reply-To: <532981@nixpkgs.nixlore.dev>
References: <532981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532981/commits/3b4f7595b9b85357656b3f5c40f1c133ab26d64d
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../disable-scripts.patch                     |    13 +
 .../proton-authenticator/missing-hashes.json  |   149 +
 .../proton-authenticator/package.json.patch   |    15 +
 .../pr/proton-authenticator/package.nix       |   103 +-
 .../by-name/pr/proton-authenticator/yarn.lock | 24762 ++++++++++++++++
 5 files changed, 25012 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/pr/proton-authenticator/disable-scripts.patch
 create mode 100644 pkgs/by-name/pr/proton-authenticator/missing-hashes.json
 create mode 100644 pkgs/by-name/pr/proton-authenticator/package.json.patch
 create mode 100644 pkgs/by-name/pr/proton-authenticator/yarn.lock

[nixlore: this patch is 950685 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/pr/proton-authenticator/disable-scripts.patch b/pkgs/by-name/pr/proton-authenticator/disable-scripts.patch
diff --git a/pkgs/by-name/pr/proton-authenticator/missing-hashes.json b/pkgs/by-name/pr/proton-authenticator/missing-hashes.json
diff --git a/pkgs/by-name/pr/proton-authenticator/package.json.patch b/pkgs/by-name/pr/proton-authenticator/package.json.patch
diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
diff --git a/pkgs/by-name/pr/proton-authenticator/yarn.lock b/pkgs/by-name/pr/proton-authenticator/yarn.lock

The whole patch: https://github.com/NixOS/nixpkgs/commit/3b4f7595b9b85357656b3f5c40f1c133ab26d64d.patch
