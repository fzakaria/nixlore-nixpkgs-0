From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textual-slider: 0.1.2 -> 0.2.0
Date: Fri, 22 Aug 2025 23:52:14 +0000
Message-ID: <436018.patch.105872591ac9@nixpkgs.nixlore.dev>
In-Reply-To: <436018@nixpkgs.nixlore.dev>
References: <436018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436018/commits/105872591ac990331e8f58ec2feaba0db1583a13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textual-slider/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/textual-slider/default.nix b/pkgs/development/python-modules/textual-slider/default.nix
index 669d80637e84..86f071f3191f 100644
--- a/pkgs/development/python-modules/textual-slider/default.nix
+++ b/pkgs/development/python-modules/textual-slider/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "textual-slider";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "TomJGooding";
