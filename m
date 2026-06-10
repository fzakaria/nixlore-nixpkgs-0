From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: set meta.donationPage
Date: Wed, 10 Jun 2026 00:04:09 +0000
Message-ID: <530141.patch.c88305b485fb@nixpkgs.nixlore.dev>
In-Reply-To: <530141@nixpkgs.nixlore.dev>
References: <530141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530141/commits/c88305b485fb2423753fa9fadf44b6d2bb495494
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index f8b254df99f3..0db8997810e4 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -141,6 +141,7 @@ let
   metaCommon = {
     description = "Open source cross-platform alternative to AirDrop";
     homepage = "https://localsend.org/";
+    donationPage = "https://localsend.org/donate";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       sikmir
