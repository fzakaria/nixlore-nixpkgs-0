From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 5.9.0 -> 5.10.1
Date: Fri, 20 Nov 2026 13:21:02 +0000
Message-ID: <590857.patch.5bd345503520@nixpkgs.nixlore.dev>
In-Reply-To: <590857@nixpkgs.nixlore.dev>
References: <590857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590857/commits/5bd3455035203be5adee1425c29040c7d67a206e
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/DNSControl/dnscontrol/releases/tag/v5.10.0
https://github.com/DNSControl/dnscontrol/releases/tag/v5.10.1
---
 pkgs/by-name/dn/dnscontrol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index bbfafb6bf3f9..352a02391287 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnscontrol";
-  version = "5.9.0";
+  version = "5.10.1";
 
   src = fetchFromGitHub {
     owner = "DNSControl";
     repo = "dnscontrol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kaj/JcxOaEpgjRqwqFhL9NO5xWINq5hdLLVMwVkCXJg=";
+    hash = "sha256-UeQUJTFku9geNTlSBc33mVvgiV6XsOPRXvHfBVctaXw=";
   };
 
-  vendorHash = "sha256-z5hcWurgL9XBzmpV7g7UHJneZkAxHT7Qc16NYkydMWw=";
+  vendorHash = "sha256-wY4FXdy8NHsz+og3VZcyWdD9KAm1/eULzTY0s1xg42w=";
 
   nativeBuildInputs = [ installShellFiles ];
 
