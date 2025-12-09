From: "Sarun Intaralawan" <sarunint@sarunint.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musescore: add sarunint as maintainer
Date: Tue, 09 Dec 2025 16:00:17 +0000
Message-ID: <469322.patch.43ead8c0d0d7@nixpkgs.nixlore.dev>
In-Reply-To: <469322@nixpkgs.nixlore.dev>
References: <469322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469322/commits/43ead8c0d0d78be0ff95d718ab5da0ba24063666
X-GitHub-Login: sarunint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index f4b4f8268529..a52420595dff 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -159,6 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       vandenoever
       doronbehar
+      sarunint
     ];
     mainProgram = "mscore";
     platforms = lib.platforms.unix;
