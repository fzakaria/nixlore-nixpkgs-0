From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: set meta.donationPage
Date: Wed, 10 Jun 2026 19:15:03 +0000
Message-ID: <530481.patch.1eff69b7f09e@nixpkgs.nixlore.dev>
In-Reply-To: <530481@nixpkgs.nixlore.dev>
References: <530481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530481/commits/1eff69b7f09e024ed3a78123ad5e131e980f1a9d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c88305b485fb2423753fa9fadf44b6d2bb495494)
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
