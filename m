From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] _7zz: specify meta.changelog
Date: Tue, 06 Oct 2026 21:06:44 +0000
Message-ID: <571053.patch.f814b595e8b0@nixpkgs.nixlore.dev>
In-Reply-To: <571053@nixpkgs.nixlore.dev>
References: <571053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571053/commits/f814b595e8b0c1f9627b3586fecacae1e19a0174
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_7/_7zz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_7/_7zz/package.nix b/pkgs/by-name/_7/_7zz/package.nix
index 6dc772e6c8a8..31e777cd3739 100644
--- a/pkgs/by-name/_7/_7zz/package.nix
+++ b/pkgs/by-name/_7/_7zz/package.nix
@@ -174,6 +174,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Command line version of the 7-Zip archiver utility";
     homepage = "https://7-zip.org";
+    changelog = "https://7-zip.org/history.txt";
     license =
       with lib.licenses;
       # 7zip code is largely lgpl2Plus
