From: "Alex Aridgides" <132923760+leapingturtlefrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kraft: rename pname from kraftkit
Date: Sat, 01 Nov 2025 05:16:56 +0000
Message-ID: <457452.patch.e48517fa4f2f@nixpkgs.nixlore.dev>
In-Reply-To: <457452@nixpkgs.nixlore.dev>
References: <457452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457452/commits/e48517fa4f2f0f2f23750998d3bc98a54c3e9554
X-GitHub-Login: leapingturtlefrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kraft/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index 4f0633489e03..fc2597ae3d3d 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -14,7 +14,7 @@
 }:
 
 buildGoModule rec {
-  pname = "kraftkit";
+  pname = "kraft";
   version = "0.12.5";
 
   src = fetchFromGitHub {
