From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml11: enable strictDeps, enable structuredAttrs
Date: Tue, 24 Nov 2026 11:56:31 +0000
Message-ID: <592540.patch.6abc9eadacb3@nixpkgs.nixlore.dev>
In-Reply-To: <592540@nixpkgs.nixlore.dev>
References: <592540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592540/commits/6abc9eadacb36c8f719ea8cce64d26cdde583b23
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml11/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index 74b4ec4f1d4e..803a56b9f773 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -48,6 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     doctest
     nlohmann_json
   ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
   doCheck = true;
 
   meta = {
