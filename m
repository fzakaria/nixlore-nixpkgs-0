From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddle2onnx: hardcore pyShortVersion to fix 404
Date: Tue, 23 Dec 2025 03:52:26 +0000
Message-ID: <473486.patch.d6b23eb8e06a@nixpkgs.nixlore.dev>
In-Reply-To: <473486@nixpkgs.nixlore.dev>
References: <473486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473486/commits/d6b23eb8e06afa906295a4e0ea7f07b37afb6e79
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddle2onnx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/paddle2onnx/default.nix b/pkgs/development/python-modules/paddle2onnx/default.nix
index bf6dae50e388..8473817ad1b0 100644
--- a/pkgs/development/python-modules/paddle2onnx/default.nix
+++ b/pkgs/development/python-modules/paddle2onnx/default.nix
@@ -12,7 +12,7 @@ let
   pname = "paddle2onnx";
   version = "2.0.1";
   format = "wheel";
-  pyShortVersion = "cp${builtins.replaceStrings [ "." ] [ "" ] python.pythonVersion}";
+  pyShortVersion = "cp312";
   src = fetchPypi {
     inherit pname version format;
     dist = pyShortVersion;
