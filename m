From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.karton-autoit-ripper: relax karton-core
Date: Sun, 22 Nov 2026 09:35:06 +0000
Message-ID: <591666.patch.b28869b864be@nixpkgs.nixlore.dev>
In-Reply-To: <591666@nixpkgs.nixlore.dev>
References: <591666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591666/commits/b28869b864be70991e0f970b39820c015c7d514b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/karton-autoit-ripper/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/karton-autoit-ripper/default.nix b/pkgs/development/python-modules/karton-autoit-ripper/default.nix
index a532f5c54b56..0da56c7be692 100644
--- a/pkgs/development/python-modules/karton-autoit-ripper/default.nix
+++ b/pkgs/development/python-modules/karton-autoit-ripper/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "autoit-ripper"
+    "karton-core"
     "malduck"
     "regex"
   ];
