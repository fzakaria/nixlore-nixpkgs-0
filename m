From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] aircrack-ng: switch to tag + hash in fetchFromGitHub and update changelog URL
Date: Thu, 09 Apr 2026 16:40:06 +0000
Message-ID: <508358.patch.d68ba5ab832a@nixpkgs.nixlore.dev>
In-Reply-To: <508358@nixpkgs.nixlore.dev>
References: <508358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508358/commits/d68ba5ab832a3f830dc34ae12983fdc93bed16f3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aircrack-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ai/aircrack-ng/package.nix b/pkgs/by-name/ai/aircrack-ng/package.nix
index ee6ec7cd52cc..c30d2704184d 100644
--- a/pkgs/by-name/ai/aircrack-ng/package.nix
+++ b/pkgs/by-name/ai/aircrack-ng/package.nix
@@ -140,6 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
         freebsd
         illumos
       ];
-    changelog = "https://github.com/aircrack-ng/aircrack-ng/blob/${finalAttrs.src.rev}/ChangeLog";
+    changelog = "https://github.com/aircrack-ng/aircrack-ng/blob/${finalAttrs.src.tag}/ChangeLog";
   };
 })
