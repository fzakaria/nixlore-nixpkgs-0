From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] rofi-bluetooth: enable structuredAttrs and strictDeps
Date: Mon, 23 Nov 2026 21:25:45 +0000
Message-ID: <592270.patch.cb689b12dd32@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/cb689b12dd32bb89ba6b519f4bae1f3c64f15c34
X-GitHub-Login: tebriel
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
 
