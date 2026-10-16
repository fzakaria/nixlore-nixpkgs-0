From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] radianWrapper: Convert to structuredAttrs
Date: Fri, 16 Oct 2026 06:11:59 +0000
Message-ID: <574718.patch.a03319104dce@nixpkgs.nixlore.dev>
In-Reply-To: <574718@nixpkgs.nixlore.dev>
References: <574718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574718/commits/a03319104dce90a4aee437e387bc77c34b954c33
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/wrapper-radian.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
index 1c340b18fcfd..16665d03f019 100644
--- a/pkgs/development/r-modules/wrapper-radian.nix
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -14,6 +14,8 @@ runCommand (radian.name + "-wrapper")
     preferLocalBuild = true;
     allowSubstitutes = false;
 
+    __structuredAttrs = true;
+
     buildInputs = [
       R
       radian
