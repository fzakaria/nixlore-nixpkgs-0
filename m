From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lowdown: enable structuredAttrs
Date: Tue, 24 Nov 2026 11:37:12 +0000
Message-ID: <592530.patch.a8d9cd5b7e32@nixpkgs.nixlore.dev>
In-Reply-To: <592530@nixpkgs.nixlore.dev>
References: <592530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592530/commits/a8d9cd5b7e32117642bff381a4f24db0b2883f1e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowdown/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lo/lowdown/package.nix b/pkgs/by-name/lo/lowdown/package.nix
index 6ca3c01d7873..4b3f88549996 100644
--- a/pkgs/by-name/lo/lowdown/package.nix
+++ b/pkgs/by-name/lo/lowdown/package.nix
@@ -113,6 +113,8 @@ stdenv.mkDerivation rec {
     inherit nix lix lowdown-unsandboxed;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://kristaps.bsd.lv/lowdown/";
     description = "Simple markdown translator";
