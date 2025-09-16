From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-web-unwrapped: 1.11.111 -> 1.11.112
Date: Tue, 16 Sep 2025 16:09:57 +0000
Message-ID: <443488.patch.a9f6bb9d7f59@nixpkgs.nixlore.dev>
In-Reply-To: <443488@nixpkgs.nixlore.dev>
References: <443488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443488/commits/a9f6bb9d7f598b84aadab082d0a38ffb0385b243
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-web/releases/tag/v1.11.112
Full changelog: https://github.com/element-hq/element-web/compare/v1.11.111...v1.11.112

Fix CVE-2025-59161 / GHSA-m6c8-98f4-75rr

(cherry picked from commit 56e40166a18075ede0ddf55e5dfd2ab4bacaaa91)
---
 pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
index 193bd755d170..1f4402615d71 100644
--- a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.11.111";
+  "version" = "1.11.112";
   "hashes" = {
-    "webSrcHash" = "sha256-dNkt8fybwTM0/27L+6o3QuhQJiwTDAN2ez+hUG/0VwE=";
-    "webYarnHash" = "sha256-2QKZu/HObwW1ugUUuSAn2zV3OESgLa6PNizL6hhCBjg=";
+    "webSrcHash" = "sha256-rWbn3ibylEchBZR8ZF6lrPBSjJvF8Ezl/+7ZzgVhz7g=";
+    "webYarnHash" = "sha256-ItrmxNlaRijNpp+gk1g3tTLw4roHuTqW2SnpapIH1Uk=";
   };
 }
