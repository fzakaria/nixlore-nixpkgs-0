From: "Nico Bellack" <nico@bellack.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] roomarranger: add changelog meta attribute
Date: Mon, 25 Aug 2025 15:27:22 +0000
Message-ID: <436800.patch.3b8f682c0d94@nixpkgs.nixlore.dev>
In-Reply-To: <436800@nixpkgs.nixlore.dev>
References: <436800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436800/commits/3b8f682c0d94d0e63b0f6ab26950f9499f08b8c3
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roomarranger/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
index 6ed69b6d8cda..c5343115baf4 100644
--- a/pkgs/by-name/ro/roomarranger/package.nix
+++ b/pkgs/by-name/ro/roomarranger/package.nix
@@ -77,6 +77,7 @@ stdenv.mkDerivation {
       Free for 30 days. Updates are free.
     '';
     homepage = "https://www.roomarranger.com/";
+    changelog = "https://www.roomarranger.com/whatsnew.txt";
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ bellackn ];
