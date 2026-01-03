From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] firezone-server-api: drop
Date: Sat, 03 Jan 2026 20:10:50 +0000
Message-ID: <476687.patch.0302a88d7e19@nixpkgs.nixlore.dev>
In-Reply-To: <476687@nixpkgs.nixlore.dev>
References: <476687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476687/commits/0302a88d7e19dab377e0268feb2349de48a9cf56
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firezone-server-api/package.nix | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/by-name/fi/firezone-server-api/package.nix

diff --git a/pkgs/by-name/fi/firezone-server-api/package.nix b/pkgs/by-name/fi/firezone-server-api/package.nix
deleted file mode 100644
index 010269382da8..000000000000
--- a/pkgs/by-name/fi/firezone-server-api/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ firezone-server }:
-firezone-server.override {
-  mixReleaseName = "api";
-}
