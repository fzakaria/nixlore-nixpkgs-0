From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modelscope: remove doronbehar from maintainers
Date: Thu, 19 Nov 2026 11:17:04 +0000
Message-ID: <590389.patch.4f64ecfd41e4@nixpkgs.nixlore.dev>
In-Reply-To: <590389@nixpkgs.nixlore.dev>
References: <590389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590389/commits/4f64ecfd41e4fe0b33028a8bf183f1587eb19be1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modelscope/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
index 8e55bf9f9104..cc47db77ac26 100644
--- a/pkgs/development/python-modules/modelscope/default.nix
+++ b/pkgs/development/python-modules/modelscope/default.nix
@@ -44,7 +44,6 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "modelscope";
     maintainers = with lib.maintainers; [
       kyehn
-      doronbehar
       ryan4yin
     ];
     knownVulnerabilities = [
