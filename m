From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.scipp: fix pyproject.toml link
Date: Sat, 24 Oct 2026 16:52:21 +0000
Message-ID: <578385.patch.6d31e8a9be1d@nixpkgs.nixlore.dev>
In-Reply-To: <578385@nixpkgs.nixlore.dev>
References: <578385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578385/commits/6d31e8a9be1d0ce7fd32dc2e08878b7daa8cf2ff
X-GitHub-Login: svistoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scipp/default.nix b/pkgs/development/python-modules/scipp/default.nix
index fa58c706cf59..c39bf6acb7d2 100644
--- a/pkgs/development/python-modules/scipp/default.nix
+++ b/pkgs/development/python-modules/scipp/default.nix
@@ -37,7 +37,7 @@
 }:
 
 let
-  # https://github.com/scipp/scipp/blob/v26.9.0/pyproject.toml#L7-L10
+  # https://github.com/scipp/scipp/blob/26.9.0/pyproject.toml#L7-L10
   pybind11' = pybind11.overridePythonAttrs (old: {
     version = "3.0.4";
     src = old.src.override {
