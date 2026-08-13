From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] orca: Remove unused `dbus-python` dependency
Date: Thu, 13 Aug 2026 22:26:21 +0000
Message-ID: <552456.patch.a154a69b9672@nixpkgs.nixlore.dev>
In-Reply-To: <552456@nixpkgs.nixlore.dev>
References: <552456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552456/commits/a154a69b9672b14607a0ce0e565e0f49028ecd0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has not been needed since 49.0:
https://gitlab.gnome.org/GNOME/orca/-/commit/5ca09c389fca8c3062c7729354d8cafc8c2861c6

(cherry picked from commit 439cf4fd668a9f734bf7fc76234ec9ce6161811a)
---
 pkgs/by-name/or/orca/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index d666bd22a269..e70af2f878d9 100644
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
