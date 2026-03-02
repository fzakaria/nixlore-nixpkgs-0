From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelane: 3.0.0.dev52 -> 3.0.0rc0
Date: Mon, 02 Mar 2026 15:13:09 +0000
Message-ID: <495865.patch.1e6f8213c4b6@nixpkgs.nixlore.dev>
In-Reply-To: <495865@nixpkgs.nixlore.dev>
References: <495865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495865/commits/1e6f8213c4b6bec6442d1c4e98f9868d1391d852
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelane/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index 00ee7810d9bb..2c1935e3931d 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -23,14 +23,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "librelane";
-  version = "3.0.0.dev52";
+  version = "3.0.0rc0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "librelane";
     repo = "librelane";
     tag = finalAttrs.version;
-    hash = "sha256-0Sh5KR0Yc4gVT2d88z1GCJZmnsE4CYMsecLjQwm/Rxs=";
+    hash = "sha256-YG1/Exm1sXqydBvXQcSvRH3DcJbBMxu4P/AHytu9JMI=";
   };
 
   build-system = [
