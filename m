From: "oddlama" <oddlama@oddlama.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firezone-server-web: drop
Date: Sat, 03 Jan 2026 20:10:51 +0000
Message-ID: <476687.patch.d11b1dc46292@nixpkgs.nixlore.dev>
In-Reply-To: <476687@nixpkgs.nixlore.dev>
References: <476687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476687/commits/d11b1dc46292a097d5af516eb6da01bd9eb9bf94
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firezone-server-web/package.nix | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/by-name/fi/firezone-server-web/package.nix

diff --git a/pkgs/by-name/fi/firezone-server-web/package.nix b/pkgs/by-name/fi/firezone-server-web/package.nix
deleted file mode 100644
index 79d430b356b1..000000000000
--- a/pkgs/by-name/fi/firezone-server-web/package.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ firezone-server }:
-firezone-server.override {
-  mixReleaseName = "web";
-}
