From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] kops: 1.33.0 -> 1.36.2
Date: Sat, 17 Oct 2026 17:06:17 +0000
Message-ID: <575334.patch.92ffbbb20437@nixpkgs.nixlore.dev>
In-Reply-To: <575334@nixpkgs.nixlore.dev>
References: <575334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575334/commits/92ffbbb20437258097ab0fa5a9f46bfc49cfab0d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Point kops at the newest release series.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 651a1ea1f429..84dd9710b7dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10265,7 +10265,7 @@ with pkgs;
     kops_1_35
     kops_1_36
     ;
-  kops = kops_1_33;
+  kops = kops_1_36;
 
   lilypond-unstable-with-fonts = lilypond-with-fonts.override {
     lilypond = lilypond-unstable;
