From: "Lu Wang" <rebmit@rebmit.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mtxclient: add rebmit to maintainers
Date: Mon, 29 Sep 2025 15:58:57 +0000
Message-ID: <447212.patch.618883d36d9c@nixpkgs.nixlore.dev>
In-Reply-To: <447212@nixpkgs.nixlore.dev>
References: <447212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447212/commits/618883d36d9cc17ba26fadd33b0188309398fce0
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtxclient/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mt/mtxclient/package.nix b/pkgs/by-name/mt/mtxclient/package.nix
index d52a70e75f33..dba49625017a 100644
--- a/pkgs/by-name/mt/mtxclient/package.nix
+++ b/pkgs/by-name/mt/mtxclient/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [
       fpletz
       pstn
+      rebmit
       rnhmjoj
     ];
     platforms = platforms.all;
