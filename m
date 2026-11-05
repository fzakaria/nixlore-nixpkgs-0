From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] lima-additional-guestagents: enable structuredAttrs
Date: Thu, 05 Nov 2026 08:13:07 +0000
Message-ID: <583510.patch.1b38037dcd04@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/1b38037dcd0439f409fec854ceb4dcf898536bbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lima/additional-guestagents.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lima/additional-guestagents.nix b/pkgs/by-name/li/lima/additional-guestagents.nix
index 49d7267220cf..c2fc25081e7f 100644
--- a/pkgs/by-name/li/lima/additional-guestagents.nix
+++ b/pkgs/by-name/li/lima/additional-guestagents.nix
@@ -15,6 +15,8 @@ buildGoModule (finalAttrs: {
   # nixpkgs-update: no auto update
   inherit (source) version src vendorHash;
 
+  __structuredAttrs = true;
+
   env.CGO_ENABLED = "0";
 
   buildPhase =
