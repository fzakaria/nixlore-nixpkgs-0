From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.beetcamp: add changelog
Date: Fri, 03 Jul 2026 21:46:11 +0000
Message-ID: <538245.patch.f51b169370e5@nixpkgs.nixlore.dev>
In-Reply-To: <538245@nixpkgs.nixlore.dev>
References: <538245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538245/commits/f51b169370e5c54cc7c687443275e3ce755483ab
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beetcamp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
index 3b8e97d9234a..1db5f0b6ebbf 100644
--- a/pkgs/development/python-modules/beetcamp/default.nix
+++ b/pkgs/development/python-modules/beetcamp/default.nix
@@ -75,6 +75,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Bandcamp autotagger source for beets (http://beets.io)";
     homepage = "https://github.com/snejus/beetcamp";
+    changelog = "https://github.com/snejus/beetcamp/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl2Only;
     maintainers = [
       lib.maintainers._9999years
