From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bant: 0.3.6 -> 0.3.7
Date: Sat, 24 Oct 2026 08:55:41 +0000
Message-ID: <578212.patch.f3a17b874358@nixpkgs.nixlore.dev>
In-Reply-To: <578212@nixpkgs.nixlore.dev>
References: <578212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578212/commits/f3a17b87435880254a4975aa820b0e48ffe8e881
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index 48ef0ce5f921..94fe3c4ac270 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -20,13 +20,13 @@ let
 in
 buildBazelPackage rec {
   pname = "bant";
-  version = "0.3.6";
+  version = "0.3.7";
 
   src = fetchFromGitHub {
     owner = "hzeller";
     repo = "bant";
     rev = "v${version}";
-    hash = "sha256-A7PwA9gxT+Jd/Z8nxycA//4db5qoSfuSGfcd2RjYpbs=";
+    hash = "sha256-AYjf4a5fKPEIQzFWGTDF2MGkVwZ5o7AP7I43whgcaMs=";
   };
 
   bazelFlags = [
