From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] tantivy-go: add kira-bruneau as maintainer
Date: Mon, 08 Sep 2025 02:30:35 +0000
Message-ID: <441095.patch.de771967db9e@nixpkgs.nixlore.dev>
In-Reply-To: <441095@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095/commits/de771967db9ec32b2bf14c8a2e0986a5161a282b
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tantivy-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index b4c98758213d..9de1f1a9ee12 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [
       autrimpo
       adda
+      kira-bruneau
     ];
   };
 }
