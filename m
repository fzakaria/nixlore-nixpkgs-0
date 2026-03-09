From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] walker: add adamcstephens as maintainer
Date: Mon, 09 Mar 2026 03:51:49 +0000
Message-ID: <498112.patch.6bbfbcaa2c6a@nixpkgs.nixlore.dev>
In-Reply-To: <498112@nixpkgs.nixlore.dev>
References: <498112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498112/commits/6bbfbcaa2c6a5ea838eb91f5288a00a289e66fdd
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 8496173e0569..2c2238b520f4 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -64,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      adamcstephens
       donovanglover
       saadndm
     ];
