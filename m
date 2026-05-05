From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.busylight-for-humans: add web as optional dependency
Date: Tue, 05 May 2026 03:33:15 +0000
Message-ID: <516724.patch.439f21a93732@nixpkgs.nixlore.dev>
In-Reply-To: <516724@nixpkgs.nixlore.dev>
References: <516724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516724/commits/439f21a937326e3f0081de5b9291a67254fbfa5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/busylight-for-humans/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
index fc46442c73ee..9950b2edc9ad 100644
--- a/pkgs/development/python-modules/busylight-for-humans/default.nix
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -43,6 +43,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   optional-dependencies = {
+    web = [ fastapi ];
     webapi = [
       fastapi
       uvicorn
