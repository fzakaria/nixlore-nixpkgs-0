From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] firezone-server-domain: drop
Date: Sat, 03 Jan 2026 20:10:52 +0000
Message-ID: <476687.patch.2c9873104540@nixpkgs.nixlore.dev>
In-Reply-To: <476687@nixpkgs.nixlore.dev>
References: <476687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476687/commits/2c987310454079e1eb1fe8664d39d35f266defe7
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firezone-server-domain/package.nix | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/by-name/fi/firezone-server-domain/package.nix

diff --git a/pkgs/by-name/fi/firezone-server-domain/package.nix b/pkgs/by-name/fi/firezone-server-domain/package.nix
deleted file mode 100644
index bba7de68004e..000000000000
--- a/pkgs/by-name/fi/firezone-server-domain/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ firezone-server }:
-firezone-server.override {
-  mixReleaseName = "domain";
-}
