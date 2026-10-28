From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl5Packages.ModuleExtractUse: move check inputs to checkInputs instead of buildInputs
Date: Wed, 28 Oct 2026 01:23:23 +0000
Message-ID: <579882.patch.6c9505eac5cf@nixpkgs.nixlore.dev>
In-Reply-To: <579882@nixpkgs.nixlore.dev>
References: <579882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579882/commits/6c9505eac5cf2e511fe562640f2249417c972299
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 623cc605ea60..21aa64b07246 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22451,7 +22451,7 @@ with self;
       ParseRecDescent
       PodStrip
     ];
-    buildInputs = [
+    checkInputs = [
       TestDeep
       TestNoWarnings
     ];
