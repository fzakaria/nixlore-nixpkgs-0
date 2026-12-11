From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] govulncheck: 1.10.0 -> 1.11.0
Date: Fri, 11 Dec 2026 02:28:19 +0000
Message-ID: <600592.patch.08629e6eea65@nixpkgs.nixlore.dev>
In-Reply-To: <600592@nixpkgs.nixlore.dev>
References: <600592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600592/commits/08629e6eea65a1536bd4884f6137ea83dd0ab1d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/govulncheck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/govulncheck/package.nix b/pkgs/by-name/go/govulncheck/package.nix
index e237ee04d225..f0932471447a 100644
--- a/pkgs/by-name/go/govulncheck/package.nix
+++ b/pkgs/by-name/go/govulncheck/package.nix
@@ -8,13 +8,13 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "govulncheck";
-  version = "1.10.0";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "vuln";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bpf9bf5D9nMet3wikioU/fRchzE6R0bQ9ErO0FGKQ7Q=";
+    hash = "sha256-4PnN2EiWoTaKhjTfb53apEKACj4Pn5Tpo24OWaXRuOo=";
   };
 
   patches = [
@@ -24,7 +24,7 @@ buildGoLatestModule (finalAttrs: {
     })
   ];
 
-  vendorHash = "sha256-tVHoUdJKPlSxYvUkKPAF9DLqFlc/IsdwVFtIJpZ9N7E=";
+  vendorHash = "sha256-5ynuZoQWrj/cS7k3XUCEXX6jx/k3lqdJzkzNs7qiEvA=";
 
   subPackages = [
     "cmd/govulncheck"
