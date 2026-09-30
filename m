From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixf,nixt,nixd: enable __structuredAttrs/separateDebugInfo
Date: Wed, 30 Sep 2026 10:12:57 +0000
Message-ID: <568564.patch.ce70553fc4a7@nixpkgs.nixlore.dev>
In-Reply-To: <568564@nixpkgs.nixlore.dev>
References: <568564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568564/commits/ce70553fc4a775108522a74f83fd2f0681e6df83
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/language-servers/nixd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
index 972edc9260b5..517a5f77d2d7 100644
--- a/pkgs/development/tools/language-servers/nixd/default.nix
+++ b/pkgs/development/tools/language-servers/nixd/default.nix
@@ -44,7 +44,9 @@ let
 
     mesonBuildType = "release";
 
+    __structuredAttrs = true;
     strictDeps = true;
+    separateDebugInfo = true;
 
     doCheck = true;
 
