From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomplate: 5.3.0 -> 5.3.1
Date: Fri, 30 Oct 2026 13:35:26 +0000
Message-ID: <580984.patch.52984f707818@nixpkgs.nixlore.dev>
In-Reply-To: <580984@nixpkgs.nixlore.dev>
References: <580984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580984/commits/52984f707818836e282e6a00a6570b580fe185dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomplate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomplate/package.nix b/pkgs/by-name/go/gomplate/package.nix
index e8fe5fa90596..05e99ebcfa19 100644
--- a/pkgs/by-name/go/gomplate/package.nix
+++ b/pkgs/by-name/go/gomplate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomplate";
-  version = "5.3.0";
+  version = "5.3.1";
 
   src = fetchFromGitHub {
     owner = "hairyhenderson";
     repo = "gomplate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rc+r+aBvFThwn+ltNLf1pXQvo1d8bGcWRDSMYAkdvw8=";
+    hash = "sha256-A42ibBugkSFaaihFjio5tXFDKhNNRlC15+Ze+JHpamk=";
   };
 
-  vendorHash = "sha256-eppN5+hakevqvY47JR4OEeGJzf5FTEoC813ixJV+KEg=";
+  vendorHash = "sha256-9PfAmh2+gGBGThY+KuECEJv7FAPVZ4GwuS14mz5s0es=";
 
   ldflags = [
     "-s"
