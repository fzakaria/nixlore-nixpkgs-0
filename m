From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ali: 0.7.5 -> 0.8.0
Date: Mon, 19 Jan 2026 06:30:36 +0000
Message-ID: <481554.patch.ff9ad94a71de@nixpkgs.nixlore.dev>
In-Reply-To: <481554@nixpkgs.nixlore.dev>
References: <481554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481554/commits/ff9ad94a71dedb9e56d35f6657bad5584c57dabc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/ali/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/ali/package.nix b/pkgs/by-name/al/ali/package.nix
index 87336219f2f8..9d4e0d807527 100644
--- a/pkgs/by-name/al/ali/package.nix
+++ b/pkgs/by-name/al/ali/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "ali";
-  version = "0.7.5";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "nakabonne";
     repo = "ali";
     tag = "v${version}";
-    hash = "sha256-/pdHlI20IzSTX2pnsbxPiJiWmOCbp13eJWLi0Tcsueg=";
+    hash = "sha256-iwuvWqDaaf/U8f4KDeq1gs+FlDoC11uDs+l2Z7Npd6M=";
   };
 
-  vendorHash = "sha256-YWx9K04kTMaI0FXebwRQVCt0nxIwZ6xlbtI2lk3qp0M=";
+  vendorHash = "sha256-pRxkRY0MkQGnNhA/3CtT0ohKAPNx8QeyuD6bcacYHGI=";
 
   meta = {
     description = "Generate HTTP load and plot the results in real-time";
