From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gophertube: 2.8.0 -> 2.8.2
Date: Mon, 24 Aug 2026 10:05:38 +0000
Message-ID: <556024.patch.302fd2a53119@nixpkgs.nixlore.dev>
In-Reply-To: <556024@nixpkgs.nixlore.dev>
References: <556024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556024/commits/302fd2a5311911a6233c6c9dc7c2c851ece5b39a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gophertube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
index 63d6932baf68..4680bca29f71 100644
--- a/pkgs/by-name/go/gophertube/package.nix
+++ b/pkgs/by-name/go/gophertube/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gophertube";
-  version = "2.8.0";
+  version = "2.8.2";
 
   src = fetchFromGitHub {
     owner = "KrishnaSSH";
     repo = "GopherTube";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0TStXYghfRR11ETJcK2lnkBtS2IUy/YgeFFn0wXpeOU=";
+    hash = "sha256-K3wVPhqMMPNsIgFYeY+syeWzpNuzOoQKP394zhYfS2w=";
   };
 
-  vendorHash = "sha256-WfVoCxzMk+h4AP1zgTNRXTpj8Ltu71YrsQ7OoU3Y4tg=";
+  vendorHash = "sha256-905OkZNMoGbRHNYV4Fg4E7PyK/E+gzCDyzCLccGsEsc=";
 
   ldflags = [
     "-X gophertube/internal/app.version=${finalAttrs.version}"
