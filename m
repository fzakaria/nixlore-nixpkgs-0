From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdbus-cpp: move systemdLibs to propagatedBuildInputs
Date: Sat, 24 Oct 2026 01:17:29 +0000
Message-ID: <578116.patch.ea458ef4dfb6@nixpkgs.nixlore.dev>
In-Reply-To: <578116@nixpkgs.nixlore.dev>
References: <578116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578116/commits/ea458ef4dfb6e8d4a7c5c12a09871cb61346ab4b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sdbus-cpp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index 5c1bb3a1e9eb..54279d7c1690 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -31,6 +31,9 @@ let
 
       buildInputs = [
         expat
+      ];
+
+      propagatedBuildInputs = [
         systemdLibs
       ];
 
