From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whisperx: relax av dependency
Date: Sat, 08 Nov 2025 23:06:47 +0000
Message-ID: <459898.patch.4730c5d4033e@nixpkgs.nixlore.dev>
In-Reply-To: <459898@nixpkgs.nixlore.dev>
References: <459898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459898/commits/4730c5d4033e41eee8faf0210d877c946c5e0676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whisperx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/whisperx/default.nix b/pkgs/development/python-modules/whisperx/default.nix
index 5d6455de1321..235bca7af2fe 100644
--- a/pkgs/development/python-modules/whisperx/default.nix
+++ b/pkgs/development/python-modules/whisperx/default.nix
@@ -60,6 +60,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [
+    "av"
     "numpy"
     "pandas"
     "pyannote-audio"
