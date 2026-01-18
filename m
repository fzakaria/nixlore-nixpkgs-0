From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nix-init: add figsoda to maintainers
Date: Sun, 18 Jan 2026 21:29:02 +0000
Message-ID: <481434.patch.5a60e18597fe@nixpkgs.nixlore.dev>
In-Reply-To: <481434@nixpkgs.nixlore.dev>
References: <481434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481434/commits/5a60e18597fe14881f7ef684e16a65e7477c9e13
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-init/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index e6a84d96ea5e..fee8f60c7566 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -95,6 +95,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/nix-community/nix-init";
     changelog = "https://github.com/nix-community/nix-init/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mpl20;
-    maintainers = [ lib.maintainers.eclairevoyant ];
+    maintainers = with lib.maintainers; [
+      eclairevoyant
+      figsoda
+    ];
   };
 })
