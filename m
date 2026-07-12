From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] orca: Remove unused `dbus-python` dependency
Date: Sun, 12 Jul 2026 19:43:29 +0000
Message-ID: <541162.patch.439cf4fd668a@nixpkgs.nixlore.dev>
In-Reply-To: <541162@nixpkgs.nixlore.dev>
References: <541162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541162/commits/439cf4fd668a9f734bf7fc76234ec9ce6161811a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has not been needed since 49.0:
https://gitlab.gnome.org/GNOME/orca/-/commit/5ca09c389fca8c3062c7729354d8cafc8c2861c6
---
 pkgs/by-name/or/orca/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index 18619dbcbd97..2ac15616ce19 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -71,7 +71,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonPath = with python3.pkgs; [
     dasbus
     pygobject3
-    dbus-python
     pyxdg
     brltty
     liblouis
