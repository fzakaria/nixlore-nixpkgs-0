From: "Muhammad Talal Anwar" <noreply@talal.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kawkab-mono-font: improve `meta`
Date: Fri, 24 Jul 2026 19:14:46 +0000
Message-ID: <545352.patch.e938fe14a6b5@nixpkgs.nixlore.dev>
In-Reply-To: <545352@nixpkgs.nixlore.dev>
References: <545352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545352/commits/e938fe14a6b5b4358e6ea43ade27bb2250d56bce
X-GitHub-Login: talal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kawkab-mono-font/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kawkab-mono-font/package.nix b/pkgs/by-name/ka/kawkab-mono-font/package.nix
index ae049ff3e876..5b7893094bda 100644
--- a/pkgs/by-name/ka/kawkab-mono-font/package.nix
+++ b/pkgs/by-name/ka/kawkab-mono-font/package.nix
@@ -23,8 +23,10 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    description = "Arab fixed-width font";
+    description = "Monospaced Arabic typeface designed for code and text-editing";
     homepage = "https://makkuk.com/kawkab-mono/";
+    downloadPage = "https://github.com/aiaf/kawkab-mono";
+    changelog = "https://github.com/aiaf/kawkab-mono/releases/tag/v${version}";
     license = lib.licenses.ofl;
   };
 }
