From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.ctranslate2: add cmakeFlags for CMake >= 3.5
Date: Wed, 08 Oct 2025 14:30:13 +0000
Message-ID: <449944.patch.a1a3e22569bf@nixpkgs.nixlore.dev>
In-Reply-To: <449944@nixpkgs.nixlore.dev>
References: <449944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449944/commits/a1a3e22569bf6c0a9154e776d40e8af8de465dc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ctranslate2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
index 031516b63965..018490ff8dac 100644
--- a/pkgs/development/python-modules/ctranslate2/default.nix
+++ b/pkgs/development/python-modules/ctranslate2/default.nix
@@ -39,6 +39,8 @@ buildPythonPackage rec {
     pyyaml
   ];
 
+  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];
+
   pythonImportsCheck = [
     # https://opennmt.net/CTranslate2/python/overview.html
     "ctranslate2"
