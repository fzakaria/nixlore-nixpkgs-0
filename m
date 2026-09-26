From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] meli: fix homepage
Date: Sat, 26 Sep 2026 10:22:10 +0000
Message-ID: <567134.patch.946c51de5279@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134/commits/946c51de527982491981e257d4dd666b33fb4406
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/meli/package.nix b/pkgs/by-name/me/meli/package.nix
index f4332eba458c..633ffb9d93fb 100644
--- a/pkgs/by-name/me/meli/package.nix
+++ b/pkgs/by-name/me/meli/package.nix
@@ -81,7 +81,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Terminal e-mail client and e-mail client library";
     mainProgram = "meli";
-    homepage = "https://meli.delivery";
+    homepage = "https://meli-email.org/";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       _0x4A6F
