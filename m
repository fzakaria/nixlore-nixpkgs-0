From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 5.8.0 -> 5.9.0
Date: Mon, 16 Nov 2026 21:31:54 +0000
Message-ID: <589187.patch.4a819fb88fa0@nixpkgs.nixlore.dev>
In-Reply-To: <589187@nixpkgs.nixlore.dev>
References: <589187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589187/commits/4a819fb88fa0285565f8f8d11fe080b2b57c4466
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DNSControl/dnscontrol/compare/v5.8.0...v5.9.0

Changelog: https://github.com/DNSControl/dnscontrol/releases/tag/v5.9.0
---
 pkgs/by-name/dn/dnscontrol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index e1c016846ebe..bbfafb6bf3f9 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnscontrol";
-  version = "5.8.0";
+  version = "5.9.0";
 
   src = fetchFromGitHub {
     owner = "DNSControl";
     repo = "dnscontrol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9DrPEIKdCrsE6Ufk+4Z07cUansC6iIuHR1vmRecF/44=";
+    hash = "sha256-kaj/JcxOaEpgjRqwqFhL9NO5xWINq5hdLLVMwVkCXJg=";
   };
 
-  vendorHash = "sha256-EqRIg0K8tiRsE7P8Z8yaDshi7GQuADb8VDy69XFKYkE=";
+  vendorHash = "sha256-z5hcWurgL9XBzmpV7g7UHJneZkAxHT7Qc16NYkydMWw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
