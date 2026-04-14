From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gophertube: 2.8.0 -> 2.8.2
Date: Tue, 14 Apr 2026 07:29:23 +0000
Message-ID: <509841.patch.42463d699b54@nixpkgs.nixlore.dev>
In-Reply-To: <509841@nixpkgs.nixlore.dev>
References: <509841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509841/commits/42463d699b547a514646efa35eefe96c7f03565b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gophertube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
index 63d6932baf68..45b735dbb1eb 100644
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
+    hash = "sha256-SGTFSD/xqFvU9zvzCv95JTK41cuUybHmJ8OcHdfq+eE=";
   };
 
-  vendorHash = "sha256-WfVoCxzMk+h4AP1zgTNRXTpj8Ltu71YrsQ7OoU3Y4tg=";
+  vendorHash = "sha256-905OkZNMoGbRHNYV4Fg4E7PyK/E+gzCDyzCLccGsEsc=";
 
   ldflags = [
     "-X gophertube/internal/app.version=${finalAttrs.version}"
