From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.signalrcore: clean up meta
Date: Wed, 08 Apr 2026 00:09:43 +0000
Message-ID: <507764.patch.67c6c471d7dc@nixpkgs.nixlore.dev>
In-Reply-To: <507764@nixpkgs.nixlore.dev>
References: <507764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507764/commits/67c6c471d7dc5c6bad0c7145818d72e92f656719
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/signalrcore/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/signalrcore/default.nix b/pkgs/development/python-modules/signalrcore/default.nix
index 072b3f785e43..9cfe19726513 100644
--- a/pkgs/development/python-modules/signalrcore/default.nix
+++ b/pkgs/development/python-modules/signalrcore/default.nix
@@ -66,12 +66,10 @@ buildPythonPackage rec {
 
   meta = {
     mainProgram = "signalrcore";
-
-    description = "A complete Python client for ASP.NET Core SignalR — supporting all transports, encodings, authentication, and reconnection strategies.";
+    description = "Complete Python client for ASP.NET Core SignalR — supporting all transports, encodings, authentication, and reconnection strategies";
     homepage = "https://mandrewcito.github.io/signalrcore";
     changelog = "https://github.com/mandrewcito/signalrcore/releases/tag/${version}";
     license = lib.licenses.mit;
-
     maintainers = with lib.maintainers; [ vaisriv ];
   };
 }
