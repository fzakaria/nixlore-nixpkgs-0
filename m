From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duti: add meta.mainProgram
Date: Thu, 04 Dec 2025 03:10:08 +0000
Message-ID: <467711.patch.eb7c6c4a4fe1@nixpkgs.nixlore.dev>
In-Reply-To: <467711@nixpkgs.nixlore.dev>
References: <467711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467711/commits/eb7c6c4a4fe159dfa92b64fc4fa15b6a4e4cb9be
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/du/duti/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/du/duti/package.nix b/pkgs/by-name/du/duti/package.nix
index 4258eaf6303b..769adfbfcbd7 100644
--- a/pkgs/by-name/du/duti/package.nix
+++ b/pkgs/by-name/du/duti/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation {
       a Microsoft Word document has a UTI of com.microsoft.word.doc. Using duti, the
       user can change which application acts as the default handler for a given UTI.
     '';
+    mainProgram = "duti";
     maintainers = with maintainers; [
       n-hass
     ];
