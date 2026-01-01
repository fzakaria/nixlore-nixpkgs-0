From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vector: add adamcstephens as maintainer
Date: Thu, 01 Jan 2026 23:31:19 +0000
Message-ID: <476073.patch.25a16a29d59a@nixpkgs.nixlore.dev>
In-Reply-To: <476073@nixpkgs.nixlore.dev>
References: <476073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476073/commits/25a16a29d59a0d8525f205e8bb97926020c4d5b3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vector/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index f0b1af619f8e..a6f5f79f5f4e 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -134,6 +134,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/vectordotdev/vector/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
+      adamcstephens
       thoughtpolice
       happysalada
     ];
