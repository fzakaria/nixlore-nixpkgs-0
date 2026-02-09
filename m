From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] iroh-ssh: add rvdp to maintainers
Date: Mon, 09 Feb 2026 00:13:39 +0000
Message-ID: <488529.patch.2e894335cd1a@nixpkgs.nixlore.dev>
In-Reply-To: <488529@nixpkgs.nixlore.dev>
References: <488529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488529/commits/2e894335cd1aa0f2243449224ffbc9e354f787c9
X-GitHub-Login: LukeDSchenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/iroh-ssh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/iroh-ssh/package.nix b/pkgs/by-name/ir/iroh-ssh/package.nix
index 175ebd665edf..cfd410ff0aed 100644
--- a/pkgs/by-name/ir/iroh-ssh/package.nix
+++ b/pkgs/by-name/ir/iroh-ssh/package.nix
@@ -40,7 +40,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "SSH to any machine without IP";
     homepage = "https://github.com/rustonbsd/iroh-ssh";
-    maintainers = with lib.maintainers; [ luke ];
+    maintainers = with lib.maintainers; [
+      luke
+      rvdp
+    ];
     license = lib.licenses.mit;
     mainProgram = "iroh-ssh";
   };
