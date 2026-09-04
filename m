From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.jax: add cuda to meta.teams
Date: Fri, 04 Sep 2026 20:46:22 +0000
Message-ID: <560004.patch.ccff57258baa@nixpkgs.nixlore.dev>
In-Reply-To: <560004@nixpkgs.nixlore.dev>
References: <560004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560004/commits/ccff57258baa86cdd1e2fa25e5bdb644f8f07aea
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 355f48fb657f..86b7641d2a37 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -194,6 +194,7 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/jax-ml/jax";
     changelog = "https://docs.jax.dev/en/latest/changelog.html";
     license = lib.licenses.asl20;
+    teams = [ lib.teams.cuda ];
     maintainers = with lib.maintainers; [
       GaetanLepage
       samuela
