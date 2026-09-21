From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trillian: 1.7.3 -> 1.8.0
Date: Mon, 21 Sep 2026 18:58:08 +0000
Message-ID: <565625.patch.39a40f3bed95@nixpkgs.nixlore.dev>
In-Reply-To: <565625@nixpkgs.nixlore.dev>
References: <565625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565625/commits/39a40f3bed952393c136006bd5c6031f27f1c52e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trillian/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trillian/package.nix b/pkgs/by-name/tr/trillian/package.nix
index 810028a124f6..dbe68e0e70a2 100644
--- a/pkgs/by-name/tr/trillian/package.nix
+++ b/pkgs/by-name/tr/trillian/package.nix
@@ -6,14 +6,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "trillian";
-  version = "1.7.3";
-  vendorHash = "sha256-PomzPYtLEDx0mjTTidfp9dlvnW4mcVIka5AekPNYU2g=";
+  version = "1.8.0";
+  vendorHash = "sha256-Xr6qRnJmsDvWD3F6quECu+icYsSUM+I87OO099xfflM=";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "trillian";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-QOR98Xpf2iwGpqzEuB58gMsbYITiksMX4JmfqiKjeVw=";
+    sha256 = "sha256-5pq2bvTujaxl7W+JswFYP1fbcV5Yd2uOqFRctiIpMv8=";
   };
 
   subPackages = [
