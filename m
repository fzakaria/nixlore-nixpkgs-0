From: "Mathieu St-Louis" <matfino+gh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] testkube: 2.5.4 -> 2.5.7
Date: Wed, 07 Jan 2026 21:41:00 +0000
Message-ID: <477877.patch.40bfc1b25367@nixpkgs.nixlore.dev>
In-Reply-To: <477877@nixpkgs.nixlore.dev>
References: <477877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477877/commits/40bfc1b25367db5ebe175424ed9f1551869648c5
X-GitHub-Login: mathstlouis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testkube/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/testkube/package.nix b/pkgs/by-name/te/testkube/package.nix
index 91b9878112ca..c676f9ab8847 100644
--- a/pkgs/by-name/te/testkube/package.nix
+++ b/pkgs/by-name/te/testkube/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule rec {
   pname = "testkube";
-  version = "2.5.4";
+  version = "2.5.7";
 
   src = fetchFromGitHub {
     owner = "kubeshop";
