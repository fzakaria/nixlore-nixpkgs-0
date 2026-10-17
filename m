From: "Katsumi Takeuchi" <contact@recutita.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: add recutita as maintainer
Date: Sat, 17 Oct 2026 08:39:04 +0000
Message-ID: <575182.patch.742d2901c9d8@nixpkgs.nixlore.dev>
In-Reply-To: <575182@nixpkgs.nixlore.dev>
References: <575182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575182/commits/742d2901c9d8ab6b12d9dcf9ba690a348027e7de
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 4478e61e2a11..58838589681f 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -256,6 +256,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       booxter
       philiptaron
+      recutita
       xddxdd
       yuannan
     ];
