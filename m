From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] go-grip: 0.5.6 -> 0.9.0
Date: Tue, 14 Apr 2026 17:35:18 +0000
Message-ID: <510032.patch.45246296a74f@nixpkgs.nixlore.dev>
In-Reply-To: <510032@nixpkgs.nixlore.dev>
References: <510032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510032/commits/45246296a74f430c2b40aa8f8c9bb3c83853b53a
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-grip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-grip/package.nix b/pkgs/by-name/go/go-grip/package.nix
index 05beeb708ec0..b71aafa0fc7e 100644
--- a/pkgs/by-name/go/go-grip/package.nix
+++ b/pkgs/by-name/go/go-grip/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "go-grip";
-  version = "0.5.6";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "chrishrb";
     repo = "go-grip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c3tl5nALPqIAMSqjbbQDi6mN6M1mKJvzxxDHcj/QyuY=";
+    hash = "sha256-HwD/pdWEEU+Hoo4HUJeK8y40jp1byNhw/TSpa5SNRak=";
   };
 
-  vendorHash = "sha256-aU6vo/uqJzctD7Q8HPFzHXVVJwMmlzQXhAA6LSkRAow=";
+  vendorHash = "sha256-QsLiCsFY6nI85jsEZtAgmObEKpBSZWhzZk+TlukM8JU=";
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
