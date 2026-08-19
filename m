From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lubelogger: add esch to maintainers
Date: Wed, 19 Aug 2026 22:08:32 +0000
Message-ID: <554487.patch.103eecaf1919@nixpkgs.nixlore.dev>
In-Reply-To: <554487@nixpkgs.nixlore.dev>
References: <554487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554487/commits/103eecaf19197dcc81b55dbdfbae672abd36004f
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lubelogger/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 856b4d099f04..d2c576c38a21 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -39,7 +39,10 @@ buildDotnetModule rec {
     homepage = "https://lubelogger.com";
     changelog = "https://github.com/hargata/lubelog/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lyndeno ];
+    maintainers = with lib.maintainers; [
+      esch
+      lyndeno
+    ];
     mainProgram = "CarCareTracker";
     platforms = lib.platforms.all;
   };
