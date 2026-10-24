From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dnsight: enable darwin support
Date: Sat, 24 Oct 2026 17:21:08 +0000
Message-ID: <578394.patch.65de4a10d96a@nixpkgs.nixlore.dev>
In-Reply-To: <578394@nixpkgs.nixlore.dev>
References: <578394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578394/commits/65de4a10d96aa88e08bcd6d25dec08cff809cde5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnsight/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dnsight/default.nix b/pkgs/development/python-modules/dnsight/default.nix
index ec8d0654a963..5bbc6d5ad08d 100644
--- a/pkgs/development/python-modules/dnsight/default.nix
+++ b/pkgs/development/python-modules/dnsight/default.nix
@@ -98,6 +98,8 @@ buildPythonPackage (finalAttrs: {
     "test_spf_overlay_flatten_and_generate"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "SDK and CLI tool for DNS, email and web security hygiene";
     homepage = "https://github.com/dnsight/dnsight";
