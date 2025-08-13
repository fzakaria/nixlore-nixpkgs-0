From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] inframap: 0.7.0 -> 0.8.0
Date: Wed, 13 Aug 2025 10:01:55 +0000
Message-ID: <433338.patch.2868267937de@nixpkgs.nixlore.dev>
In-Reply-To: <433338@nixpkgs.nixlore.dev>
References: <433338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433338/commits/2868267937de3e59a53c4670fc3b818a10800f6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inframap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inframap/package.nix b/pkgs/by-name/in/inframap/package.nix
index d8af2a520da9..56a9bdac425d 100644
--- a/pkgs/by-name/in/inframap/package.nix
+++ b/pkgs/by-name/in/inframap/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "inframap";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "cycloidio";
     repo = "inframap";
     rev = "v${version}";
-    hash = "sha256-jV9mMJNSsRWdbvHr7OvF1cF2KVqxUEjlM9AaVMxNqBI=";
+    hash = "sha256-IdXP/gw81rQsaHz+uwEB9ThtHlbPYLXcYTYdwJynpVU=";
   };
 
   ldflags = [
