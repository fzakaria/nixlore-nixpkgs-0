From: "Glenn Pratt" <gpratt@akamai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-envtest: 0.19.0 -> 0.22.3
Date: Tue, 14 Oct 2025 23:11:41 +0000
Message-ID: <452099.patch.47b086bea6cf@nixpkgs.nixlore.dev>
In-Reply-To: <452099@nixpkgs.nixlore.dev>
References: <452099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452099/commits/47b086bea6cf5f1d4fd7dc1c2a102a85a0b16883
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setup-envtest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/setup-envtest/package.nix b/pkgs/by-name/se/setup-envtest/package.nix
index 32b38df934b5..93b289f261d3 100644
--- a/pkgs/by-name/se/setup-envtest/package.nix
+++ b/pkgs/by-name/se/setup-envtest/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule rec {
   pname = "setup-envtest";
-  version = "0.19.0";
+  version = "0.22.3";
 
   src =
     fetchFromGitHub {
       owner = "kubernetes-sigs";
       repo = "controller-runtime";
       rev = "v${version}";
-      hash = "sha256-9AqZMiA+OIJD+inmeUc/lq57kV7L85jk1I4ywiSKirg=";
+      hash = "sha256-Al1MILraagj5b2AatweT3uGv/xpFYgLN/vEXCE/w630=";
     }
     + "/tools/setup-envtest";
 
-  vendorHash = "sha256-sn3HiKTpQzjrFTOVOGFJwoNpxU+XWgkWD2EOcPilePY=";
+  vendorHash = "sha256-1WxRIvzVUg+6XUWTAs6SVR12vGihUFkuwH1jH10Oa50=";
 
   ldflags = [
     "-s"
