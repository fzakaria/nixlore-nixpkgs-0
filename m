From: "fluddsskark" <129863335+fluddsskark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update hash for dethrace package source
Date: Tue, 24 Nov 2026 18:42:58 +0000
Message-ID: <592675.patch.9216a745ca68@nixpkgs.nixlore.dev>
In-Reply-To: <592675@nixpkgs.nixlore.dev>
References: <592675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592675/commits/9216a745ca689c7ca8160d16ff213369a4f93e35
X-GitHub-Login: fluddsskark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/dethrace/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/dethrace/package.nix b/pkgs/by-name/de/dethrace/package.nix
index 6d479d2fdca9..3249c87883f6 100644
--- a/pkgs/by-name/de/dethrace/package.nix
+++ b/pkgs/by-name/de/dethrace/package.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dethrace-labs";
     repo = "dethrace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0gow6Dc64MrFTzeZgzT/NHw9XSE98KS5+opGNKwrioM=";
+    hash = "sha256-yo5AXLMSEFlWe/BV/At7XL2yJQ9hgcMZfC3hu5KEF8Y=";
     fetchSubmodules = true;
   };
 
