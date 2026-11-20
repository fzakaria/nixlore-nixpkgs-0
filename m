From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/38] rofi-bluetooth: enable structuredAttrs and strictDeps
Date: Fri, 20 Nov 2026 18:47:04 +0000
Message-ID: <590958.patch.cb689b12dd32@nixpkgs.nixlore.dev>
In-Reply-To: <590958@nixpkgs.nixlore.dev>
References: <590958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590958/commits/cb689b12dd32bb89ba6b519f4bae1f3c64f15c34
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.2-Sol)
---
 pkgs/by-name/ro/rofi-bluetooth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ro/rofi-bluetooth/package.nix b/pkgs/by-name/ro/rofi-bluetooth/package.nix
index 3f84134195d7..8685540bdc91 100644
--- a/pkgs/by-name/ro/rofi-bluetooth/package.nix
+++ b/pkgs/by-name/ro/rofi-bluetooth/package.nix
@@ -9,6 +9,9 @@
 }:
 
 stdenv.mkDerivation {
+  __structuredAttrs = true;
+  strictDeps = true;
+
   pname = "rofi-bluetooth";
   version = "0-unstable-2025-04-14";
 
