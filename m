From: "Ulrik Strid" <ulrik@strid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gtts: unbreak after click update
Date: Tue, 21 Oct 2025 12:22:23 +0000
Message-ID: <454188.patch.cfc3026c045b@nixpkgs.nixlore.dev>
In-Reply-To: <454188@nixpkgs.nixlore.dev>
References: <454188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454188/commits/cfc3026c045b496f6b636b6b2a66dac7886ca6cb
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gtts/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gtts/default.nix b/pkgs/development/python-modules/gtts/default.nix
index 36b3f6835d75..e2600b603268 100644
--- a/pkgs/development/python-modules/gtts/default.nix
+++ b/pkgs/development/python-modules/gtts/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
     hash = "sha256-ryTR7cESDO9pH5r2FBz+6JuNMEQr39hil/FSklgaIGg=";
   };
 
+  pythonRelaxDeps = [ "click" ];
+
   build-system = [ setuptools ];
 
   dependencies = [
