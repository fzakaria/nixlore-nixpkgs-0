From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/50] python3Packages.iso3166: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:19:58 +0000
Message-ID: <471221.patch.76e89fe3be1f@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/76e89fe3be1f4613fe1a49ffe7019530c70be7b7
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso3166/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/iso3166/default.nix b/pkgs/development/python-modules/iso3166/default.nix
index 4edb40d65245..0debdc3a787b 100644
--- a/pkgs/development/python-modules/iso3166/default.nix
+++ b/pkgs/development/python-modules/iso3166/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "deactivated";
     repo = "python-iso3166";
     tag = "v${version}";
-    hash = "sha256-/y7c2qSA6+WKUP9YTSaMBjBxtqAuF4nB3MKvL5P6vL0=";
+    hash = "sha256-qJYw1FlhQD9EI3xCRv3U6fkKxHoAqNfO8myItki1C0g=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
