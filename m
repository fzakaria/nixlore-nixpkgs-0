From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] geogebra6: add maintainer iedame
Date: Fri, 17 Oct 2025 06:12:14 +0000
Message-ID: <452834.patch.07d391d4e591@nixpkgs.nixlore.dev>
In-Reply-To: <452834@nixpkgs.nixlore.dev>
References: <452834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452834/commits/07d391d4e5917d54451cedd5326a7e44f86ea94a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geogebra6/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index 3f9b349401b1..ce76216cf6bc 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -25,6 +25,7 @@ let
     maintainers = with maintainers; [
       voidless
       sikmir
+      iedame
     ];
     license = licenses.geogebra;
     sourceProvenance = with sourceTypes; [
