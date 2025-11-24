From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] croc: Add changelog
Date: Mon, 24 Nov 2025 17:03:05 +0000
Message-ID: <464629.patch.97905fd3cd67@nixpkgs.nixlore.dev>
In-Reply-To: <464629@nixpkgs.nixlore.dev>
References: <464629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464629/commits/97905fd3cd67b1f02dfe743b4ef74826fba45b5c
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/croc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 1b65046c17e2..4630d7c0ee8e 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -66,6 +66,7 @@ buildGoModule (finalAttrs: {
       - Does not require a server or port-forwarding
     '';
     homepage = "https://github.com/schollz/croc";
+    changelog = "https://github.com/schollz/croc/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
     maintainers = with maintainers; [
       equirosa
