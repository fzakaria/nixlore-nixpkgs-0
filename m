From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-oauthapp: 3.4.0 -> 3.4.1
Date: Mon, 05 Oct 2026 15:46:26 +0000
Message-ID: <570555.patch.81ca52097758@nixpkgs.nixlore.dev>
In-Reply-To: <570555@nixpkgs.nixlore.dev>
References: <570555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570555/commits/81ca52097758cb6c6eb3cb20ec48e34ee3f0b387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openbao/plugins/secrets-oauthapp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
index a199dcfef33d..1347ef4d7e95 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-oauthapp/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "openbao-plugin-secrets-oauthapp";
-  version = "3.4.0";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugin-secrets-oauthapp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tgHdZikhl77qlb7br92LofBXBkdAKYZZ4syMUnCsKsM=";
+    hash = "sha256-/ww6SpHxPWiChbiU1J7b8pd3pxSCUplj7ncju6Dg1ow=";
   };
 
-  vendorHash = "sha256-AVgAWUVXGl3evrSchNxh3x6T1I1UcNQmiQ/V+EW7jUM=";
+  vendorHash = "sha256-NpB/ZlXDZ9TRKIK5m5o2QMrjduvR9n2CFc3DKndcNoU=";
 
   subPackages = [ "cmd/openbao-plugin-secrets-oauthapp" ];
 
