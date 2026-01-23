From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] carapace: fix build with `proxyVendor`
Date: Fri, 23 Jan 2026 05:18:52 +0000
Message-ID: <482927.patch.aadbc230085d@nixpkgs.nixlore.dev>
In-Reply-To: <482927@nixpkgs.nixlore.dev>
References: <482927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482927/commits/aadbc230085d49551a6521e9c4b37bc6f1a872bc
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carapace/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/carapace/package.nix b/pkgs/by-name/ca/carapace/package.nix
index f258f37fe9d3..5a00e373f0d8 100644
--- a/pkgs/by-name/ca/carapace/package.nix
+++ b/pkgs/by-name/ca/carapace/package.nix
@@ -20,6 +20,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-eADiOSLqouH9saTgbbQY18wc3DxCBvqdVKI32I7sTWQ=";
 
+  proxyVendor = true;
+
   ldflags = [
     "-s"
     "-w"
