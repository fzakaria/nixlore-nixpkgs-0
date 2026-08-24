From: "lukas-sgx" <lukas.soigneux@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roxctl: 4.11.2 -> 5.0.x
Date: Mon, 24 Aug 2026 19:15:29 +0000
Message-ID: <556166.patch.2478810ca175@nixpkgs.nixlore.dev>
In-Reply-To: <556166@nixpkgs.nixlore.dev>
References: <556166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556166/commits/2478810ca17550969538f1aed779eb4f5d02fbc8
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roxctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roxctl/package.nix b/pkgs/by-name/ro/roxctl/package.nix
index e2be7a3e2593..ee318b29d423 100644
--- a/pkgs/by-name/ro/roxctl/package.nix
+++ b/pkgs/by-name/ro/roxctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "roxctl";
-  version = "4.11.2";
+  version = "5.0.x";
 
   src = fetchFromGitHub {
     owner = "stackrox";
     repo = "stackrox";
     rev = finalAttrs.version;
-    sha256 = "sha256-3bfVcbSBmfiNuwi4LjXrfKrjcCbIWvAScfDvkueypXM=";
+    sha256 = "sha256-DDXEeIgYeafCi/9FznCt/iG1xlU0AbOyQaRRnzdfDxQ=";
   };
 
-  vendorHash = "sha256-IueB6Ricl1IFolxnsEVmMU6JtlncA9spDp4/YU8wci4=";
+  vendorHash = "sha256-e8CkGQUri9dTLcVVeHRI2UbDuSIFnYzo2+B4f7cuBJg=";
 
   nativeBuildInputs = [ installShellFiles ];
 
