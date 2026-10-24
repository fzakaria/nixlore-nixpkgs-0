From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscontrol: 5.4.0 -> 5.7.0
Date: Sat, 24 Oct 2026 00:40:52 +0000
Message-ID: <578105.patch.f32fcc70394d@nixpkgs.nixlore.dev>
In-Reply-To: <578105@nixpkgs.nixlore.dev>
References: <578105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578105/commits/f32fcc70394d6fa4605ce24fe133b054ae6e24b7
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DNSControl/dnscontrol/compare/v5.4.0...v5.7.0

Changelog:
https://github.com/DNSControl/dnscontrol/releases/tag/v5.5.0
https://github.com/DNSControl/dnscontrol/releases/tag/v5.6.0
https://github.com/DNSControl/dnscontrol/releases/tag/v5.7.0
---
 pkgs/by-name/dn/dnscontrol/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnscontrol/package.nix b/pkgs/by-name/dn/dnscontrol/package.nix
index 43687ad843c4..dcede18b72df 100644
--- a/pkgs/by-name/dn/dnscontrol/package.nix
+++ b/pkgs/by-name/dn/dnscontrol/package.nix
@@ -9,16 +9,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "dnscontrol";
-  version = "5.4.0";
+  version = "5.7.0";
 
   src = fetchFromGitHub {
     owner = "DNSControl";
     repo = "dnscontrol";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kub4DguRCOybMY5YehhPuGXK1q3Zm0nunU00l33fK1U=";
+    hash = "sha256-QwHyoQQavJlnGv5gAtYg8bMBPPDSKSKsRfVFnNqAzIE=";
   };
 
-  vendorHash = "sha256-aEhK1Q/A8rrzNR75QEZJ7+03fJxDv19jakVkgDWyBk4=";
+  vendorHash = "sha256-ZD36fNSScWHcroCGNu5Jo91rkyFYavLdNZVYsFDBJn0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
