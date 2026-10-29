From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opa-envoy-plugin: 1.21.2-envoy-3 -> 1.22.0-envoy
Date: Thu, 29 Oct 2026 16:30:51 +0000
Message-ID: <580580.patch.a780734c2889@nixpkgs.nixlore.dev>
In-Reply-To: <580580@nixpkgs.nixlore.dev>
References: <580580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580580/commits/a780734c2889fc7dea1f36f18ad7867772d641f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opa-envoy-plugin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opa-envoy-plugin/package.nix b/pkgs/by-name/op/opa-envoy-plugin/package.nix
index d116167f240f..fc47169b270f 100644
--- a/pkgs/by-name/op/opa-envoy-plugin/package.nix
+++ b/pkgs/by-name/op/opa-envoy-plugin/package.nix
@@ -14,16 +14,16 @@ assert
 
 buildGoModule (finalAttrs: {
   pname = "opa-envoy-plugin";
-  version = "1.21.2-envoy-3";
+  version = "1.22.0-envoy";
 
   src = fetchFromGitHub {
     owner = "open-policy-agent";
     repo = "opa-envoy-plugin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SRxZUREiPMn+GVYt0qvZfCEDdCa90M8k+ZDNxOdpgMc=";
+    hash = "sha256-mcW7uzZglK3CVu51NBfWIDVUtv6RIwIn7fzgLyKTNHk=";
   };
 
-  vendorHash = "sha256-lbnLMtrp6sjccJPla51czGvgtYihfEJsY06/kVPr2uk=";
+  vendorHash = "sha256-WTuHVqCg5cBfv7EhBEt+Ems2/jKg4/gwymHAWkCCPBY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
