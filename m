From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] music-assistant: remove emilylange from maintainers
Date: Mon, 28 Sep 2026 15:35:02 +0000
Message-ID: <567915.patch.77b64b02dbda@nixpkgs.nixlore.dev>
In-Reply-To: <567915@nixpkgs.nixlore.dev>
References: <567915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567915/commits/77b64b02dbdaf70f24467e0c81cdcb8013cff0cc
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

due to lack of interest and lack of time
---
 pkgs/by-name/mu/music-assistant/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 5ec0e8f640b1..3223be4b2999 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -349,7 +349,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       hexa
-      emilylange
     ];
     mainProgram = "mass";
   };
