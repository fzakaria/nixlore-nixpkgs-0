From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/53] podman-bootc: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:56 +0000
Message-ID: <514908.patch.8da21eb03a12@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/8da21eb03a12473a97881ebce3df2b78cca574e8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/podman-bootc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/podman-bootc/package.nix b/pkgs/by-name/po/podman-bootc/package.nix
index 7c61bca20a66..59c7fa4388c0 100644
--- a/pkgs/by-name/po/podman-bootc/package.nix
+++ b/pkgs/by-name/po/podman-bootc/package.nix
@@ -15,7 +15,7 @@ buildGoModule (finalAttrs: {
   version = "0.1.2";
 
   src = fetchFromGitHub {
-    owner = "containers";
+    owner = "bootc-dev";
     repo = "podman-bootc";
     tag = "v${finalAttrs.version}";
     hash = "sha256-Hxg2QSedPAWYZpuesUEFol9bpTppjB0/MpCcB+txMDc=";
@@ -62,8 +62,8 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Streamlining podman+bootc interactions";
-    homepage = "https://github.com/containers/podman-bootc";
-    changelog = "https://github.com/containers/podman-bootc/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/bootc-dev/podman-bootc";
+    changelog = "https://github.com/bootc-dev/podman-bootc/releases/tag/${finalAttrs.src.tag}";
     maintainers = with lib.maintainers; [ evan-goode ];
     license = lib.licenses.asl20;
     # x86_64-darwin does not seem to be supported at this time:
