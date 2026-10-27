From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb, python3Packages.duckdb: add `_81reap` as maintainer
Date: Tue, 27 Oct 2026 03:57:18 +0000
Message-ID: <579506.patch.7b733878723c@nixpkgs.nixlore.dev>
In-Reply-To: <579506@nixpkgs.nixlore.dev>
References: <579506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579506/commits/7b733878723c0702a83d2c78803a0ee18c858009
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain `duckdb-odbc` and review DuckDB updates. `python3Packages.duckdb` takes its version and hash from duckdb so volunteering as maintiner as I can help out in both.

rev :: https://github.com/NixOS/nixpkgs/pull/579495#issuecomment-6433360258
---
 pkgs/by-name/du/duckdb/package.nix                 | 1 +
 pkgs/development/python-modules/duckdb/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 6958e97117f3..39395178a276 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -191,6 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "duckdb";
     maintainers = with lib.maintainers; [
+      _81reap
       cameronraysmith
       costrouc
       cpcloud
diff --git a/pkgs/development/python-modules/duckdb/default.nix b/pkgs/development/python-modules/duckdb/default.nix
index edc2419ab06a..51ae4bb2466e 100644
--- a/pkgs/development/python-modules/duckdb/default.nix
+++ b/pkgs/development/python-modules/duckdb/default.nix
@@ -154,6 +154,7 @@ buildPythonPackage rec {
     homepage = "https://duckdb.org/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      _81reap
       cameronraysmith
       cpcloud
     ];
