From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metadata: add debtquity as maintainer
Date: Mon, 31 Aug 2026 04:41:18 +0000
Message-ID: <558239.patch.475ca4e8993a@nixpkgs.nixlore.dev>
In-Reply-To: <558239@nixpkgs.nixlore.dev>
References: <558239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558239/commits/475ca4e8993a21f5da739b9b72307f97a5c7f667
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* no maintainer, will adopt the package
---
 pkgs/by-name/me/metadata/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/metadata/package.nix b/pkgs/by-name/me/metadata/package.nix
index 2a40294dc12c..fe94d7b6c789 100644
--- a/pkgs/by-name/me/metadata/package.nix
+++ b/pkgs/by-name/me/metadata/package.nix
@@ -49,9 +49,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Media metadata parser and formatter designed for human consumption, powered by FFmpeg";
-    maintainers = [ ];
     license = lib.licenses.mit;
     homepage = "https://github.com/zmwangx/metadata";
     mainProgram = "metadata";
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
   };
 })
