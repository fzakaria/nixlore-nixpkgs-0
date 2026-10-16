From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen-unwrapped: enable structuredAttrs
Date: Fri, 16 Oct 2026 19:12:23 +0000
Message-ID: <574942.patch.4862ad378961@nixpkgs.nixlore.dev>
In-Reply-To: <574942@nixpkgs.nixlore.dev>
References: <574942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574942/commits/4862ad378961855b636c8b3617227cf912d27cfd
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bindgen/unwrapped.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/bindgen/unwrapped.nix b/pkgs/development/tools/rust/bindgen/unwrapped.nix
index 74fb790d56cb..24e7fa9e057b 100644
--- a/pkgs/development/tools/rust/bindgen/unwrapped.nix
+++ b/pkgs/development/tools/rust/bindgen/unwrapped.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage rec {
   pname = "rust-bindgen-unwrapped";
   version = "0.72.1";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     pname = "bindgen-cli";
     inherit version;
