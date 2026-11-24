From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nlohmann_json: enable strictDeps
Date: Tue, 24 Nov 2026 12:04:58 +0000
Message-ID: <592542.patch.12f6e04ee11c@nixpkgs.nixlore.dev>
In-Reply-To: <592542@nixpkgs.nixlore.dev>
References: <592542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592542/commits/12f6e04ee11ca3b5226ee6a4e5d44ede61716498
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
index bdff12968f83..1aed180f0886 100644
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     # .pc file uses INCLUDEDIR as a relative path
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
