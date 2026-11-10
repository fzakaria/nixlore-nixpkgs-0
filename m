From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sundtek: fix hashes
Date: Tue, 10 Nov 2026 06:27:54 +0000
Message-ID: <585938.patch.50566f450f8e@nixpkgs.nixlore.dev>
In-Reply-To: <585938@nixpkgs.nixlore.dev>
References: <585938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585938/commits/50566f450f8e51427bbe9cb7d23d2e5074bdafcd
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sundtek/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/sundtek/package.nix b/pkgs/by-name/su/sundtek/package.nix
index 61845738a6b9..f25a5fbf76e1 100644
--- a/pkgs/by-name/su/sundtek/package.nix
+++ b/pkgs/by-name/su/sundtek/package.nix
@@ -20,9 +20,9 @@ let
   sha256 =
     with stdenv.hostPlatform;
     if isx86_64 then
-      "1jfsng5n3phw5rqpkid9m5j7m7zgj5bifh7swvba7f97y6imdaax"
+      "1fid37p37lvscixcdlcs1b5wkyphs29kmh0iz7vvhpsrnfd7i0bc"
     else
-      "15y6r5w306pcq4g1rn9f7vf70f3a7qhq237ngaf0wxh2nr0aamxp";
+      "1vla84badxzhccb3mxwvywqyjqbp7m0i019wyg68rr8h4rhpn9yp";
 in
 stdenv.mkDerivation {
   src = fetchurl {
