From: "Zahid Kizmaz" <tech@zahid.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vacuum-go 0.17.12 -> 0.18.3
Date: Wed, 17 Sep 2025 14:03:42 +0000
Message-ID: <443752.patch.525962dd5a8c@nixpkgs.nixlore.dev>
In-Reply-To: <443752@nixpkgs.nixlore.dev>
References: <443752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443752/commits/525962dd5a8c07c440e9349e3fbb0b52a4585712
X-GitHub-Login: zahidkizmaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vacuum-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/va/vacuum-go/package.nix b/pkgs/by-name/va/vacuum-go/package.nix
index 5cc6e7f0c31f..1e70e35a4aaa 100644
--- a/pkgs/by-name/va/vacuum-go/package.nix
+++ b/pkgs/by-name/va/vacuum-go/package.nix
@@ -7,17 +7,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "vacuum-go";
-  version = "0.17.12";
+  version = "0.18.3";
 
   src = fetchFromGitHub {
     owner = "daveshanley";
     repo = "vacuum";
     # using refs/tags because simple version gives: 'the given path has multiple possibilities' error
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1129ovv85oh2eFgGm2U2pQ8mglWzjyueScshwNlXe8s=";
+    hash = "sha256-kz5QCxItcrDMnAbwwI/8xhnn74DWzkkJkFX1QRMGwSc=";
   };
 
-  vendorHash = "sha256-sdm3RKtHB9uWZy9N+bEz0gRKBU0EuYvX9J15Wj7GmAU=";
+  vendorHash = "sha256-2GN8YTMO2Vrr0uJMBUNqdj79elJot2OH8xTAc2TfLeE=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
