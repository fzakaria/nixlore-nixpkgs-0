From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btfdump: enable structuredAttrs
Date: Fri, 27 Nov 2026 22:41:50 +0000
Message-ID: <594365.patch.32c7a754b2e6@nixpkgs.nixlore.dev>
In-Reply-To: <594365@nixpkgs.nixlore.dev>
References: <594365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594365/commits/32c7a754b2e6725e3a042c832feae0b18721c9a3
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btfdump/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bt/btfdump/package.nix b/pkgs/by-name/bt/btfdump/package.nix
index f7b97a1c6d83..29264b5021c4 100644
--- a/pkgs/by-name/bt/btfdump/package.nix
+++ b/pkgs/by-name/bt/btfdump/package.nix
@@ -13,6 +13,8 @@ rustPlatform.buildRustPackage rec {
   pname = "btfdump";
   version = "0.0.4";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     inherit pname version;
     hash = "sha256-iLYGFXB4goiY7eJXXBhX9Y1TOltsW40ogeBhvTV2NvU=";
