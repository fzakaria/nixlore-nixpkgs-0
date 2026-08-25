From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubecolor: 0.6.0 -> 0.7.1
Date: Tue, 25 Aug 2026 20:14:23 +0000
Message-ID: <556518.patch.7641c7b48e7e@nixpkgs.nixlore.dev>
In-Reply-To: <556518@nixpkgs.nixlore.dev>
References: <556518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556518/commits/7641c7b48e7e42df0214f78375c9beef953df23c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubecolor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubecolor/package.nix b/pkgs/by-name/ku/kubecolor/package.nix
index b56665058b86..398d25cb6a05 100644
--- a/pkgs/by-name/ku/kubecolor/package.nix
+++ b/pkgs/by-name/ku/kubecolor/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubecolor";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "kubecolor";
     repo = "kubecolor";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-1eLt75w/l6AQDDUMhKIvWnaQox87r5M3c30AtpNyZFw=";
+    sha256 = "sha256-C/AKB4hUt56mWi1m4oH5PilHB8+NTzFccYDt+bg2ub0=";
   };
 
-  vendorHash = "sha256-oTeDByJ81eWCCsIHyuScQS+lhE9cHqiATIlw2UdUZNo=";
+  vendorHash = "sha256-XJoKoLKGR3iGgTT9PUpxhC8clzcafqshyvuCfYCv954=";
 
   ldflags = [
     "-s"
