From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pwdsafety: 0.4.1 -> 0.4.2
Date: Sat, 21 Mar 2026 08:19:20 +0000
Message-ID: <501882.patch.78f7ae0e370a@nixpkgs.nixlore.dev>
In-Reply-To: <501882@nixpkgs.nixlore.dev>
References: <501882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501882/commits/78f7ae0e370aca326549518d2cb74594c053dbbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pw/pwdsafety/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pw/pwdsafety/package.nix b/pkgs/by-name/pw/pwdsafety/package.nix
index 97f3d420c2ae..f822c3b9dfb5 100644
--- a/pkgs/by-name/pw/pwdsafety/package.nix
+++ b/pkgs/by-name/pw/pwdsafety/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pwdsafety";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "edoardottt";
     repo = "pwdsafety";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qFYy22d8DqzsphdO1pCYiIKf1P2yQ4w+R1+K2sHI2kk=";
+    hash = "sha256-/kLnlOJu+G+RDVhjH+zsXzF2PdFhqu8ZOz72wqbuixU=";
   };
 
-  vendorHash = "sha256-CUwgAkCYc3U86QJo4RyWGqTYdx21Ysct0HBnU9w4YyU=";
+  vendorHash = "sha256-4Nd4QU934XpCOH6aqiGLvRbfuPu+z4WwzxBIb/SPH8w=";
 
   ldflags = [
     "-w"
