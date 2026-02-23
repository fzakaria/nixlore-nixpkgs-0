From: "Subserial (EVR-00)" <me@subserial.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add Subserial
Date: Mon, 23 Feb 2026 07:36:40 +0000
Message-ID: <493234.patch.7d707c982efb@nixpkgs.nixlore.dev>
In-Reply-To: <493234@nixpkgs.nixlore.dev>
References: <493234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493234/commits/7d707c982efb318a30a201ba025c5ddcb5a82e7b
X-GitHub-Login: Subserial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     | 7 +++++++
 pkgs/by-name/wa/wayshot/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9dbde11fb72a..41b676067488 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25712,6 +25712,13 @@
     githubId = 12984845;
     name = "Subhrajyoti Sen";
   };
+  Subserial = {
+    email = "me@subserial.website";
+    github = "Subserial";
+    githubId = 25187940;
+    matrix = "@me:subserial.website";
+    name = "Subserial";
+  };
   sudo-mac = {
     email = "dreems2reality@gmail.com";
     github = "sudo-mac";
diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index e7d304b58f09..28c0cc15b67f 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       dit7ya
       id3v1669
+      Subserial
     ];
     platforms = lib.platforms.linux;
     mainProgram = "wayshot";
