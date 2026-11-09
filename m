From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.37.1 -> 2.37.2
Date: Mon, 09 Nov 2026 17:08:48 +0000
Message-ID: <585584.patch.d2d5bedc3814@nixpkgs.nixlore.dev>
In-Reply-To: <585584@nixpkgs.nixlore.dev>
References: <585584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585584/commits/d2d5bedc3814a28e2e262ebb8b0d084244d7a1b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntfy-sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 8afb26eaba6b..ebf1f5599dc2 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -38,13 +38,13 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.37.1";
+    version = "2.37.2";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-+T8Ke1NnjndiA9+y85zrsE4WOOLo9bt71EuhPotpOwQ=";
+      hash = "sha256-1P2Z/wUeRJIuAq3EU4MpTUlw3YyDY0QCM0U8JQyoOoE=";
     };
 
     vendorHash = "sha256-MRQvbXBKZv5M0VGqB47bSNaDxNax6cs16onvB6dFFi8=";
