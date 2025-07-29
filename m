From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] kopia: add blenderfreaky and nadir-ishiguro as maintainers
Date: Tue, 29 Jul 2025 11:28:27 +0000
Message-ID: <429323.patch.2a4ccacb2e3c@nixpkgs.nixlore.dev>
In-Reply-To: <429323@nixpkgs.nixlore.dev>
References: <429323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429323/commits/2a4ccacb2e3c99bf0eb02c410d8d6570ee0a8a11
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kopia/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
index aa8cd8124884..50341a5d25cd 100644
--- a/pkgs/by-name/ko/kopia/package.nix
+++ b/pkgs/by-name/ko/kopia/package.nix
@@ -52,6 +52,10 @@ buildGoModule rec {
     description = "Cross-platform backup tool with fast, incremental backups, client-side end-to-end encryption, compression and data deduplication";
     mainProgram = "kopia";
     license = lib.licenses.asl20;
-    maintainers = with lib; [ maintainers.bbigras ];
+    maintainers = with lib.maintainers; [
+      bbigras
+      blenderfreaky
+      nadir-ishiguro
+    ];
   };
 }
