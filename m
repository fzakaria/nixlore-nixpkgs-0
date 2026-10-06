From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tt-burnin: relax pyluwen
Date: Tue, 06 Oct 2026 17:41:34 +0000
Message-ID: <570954.patch.2c0d68f401d1@nixpkgs.nixlore.dev>
In-Reply-To: <570954@nixpkgs.nixlore.dev>
References: <570954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570954/commits/2c0d68f401d125c5c5078729dd3874e4600142f3
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-burnin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
index 087872cea41e..c215a58fb6bc 100644
--- a/pkgs/by-name/tt/tt-burnin/package.nix
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -24,6 +24,8 @@ python313Packages.buildPythonApplication (finalAttrs: {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [ "pyluwen" ];
+
   dependencies = with python313Packages; [
     pyluwen
     tt-tools-common
