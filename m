From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ffmpeg-progress-yield: convert to pyproject
Date: Sun, 31 Aug 2025 14:10:22 +0000
Message-ID: <438922.patch.004a67c6bc6d@nixpkgs.nixlore.dev>
In-Reply-To: <438922@nixpkgs.nixlore.dev>
References: <438922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438922/commits/004a67c6bc6dbb169d5217213db191c22b1df2f4
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-progress-yield/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index 5a3f8afce1ad..8470813caa61 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -14,7 +14,7 @@
 buildPythonPackage rec {
   pname = "ffmpeg-progress-yield";
   version = "1.0.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
