From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] supercollider: add `meta.mainProgram`
Date: Sun, 17 Aug 2025 10:36:07 +0000
Message-ID: <434444.patch.1ff6e943442b@nixpkgs.nixlore.dev>
In-Reply-To: <434444@nixpkgs.nixlore.dev>
References: <434444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434444/commits/1ff6e943442bb68a96a97d3b41dd923d1ba7769c
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 7720898e2434..cd00191a821b 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -110,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Programming language for real time audio synthesis";
     homepage = "https://supercollider.github.io";
     changelog = "https://github.com/supercollider/supercollider/blob/Version-${finalAttrs.version}/CHANGELOG.md";
+    mainProgram = "scide";
     maintainers = [ ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
