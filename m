From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/52] speedtest: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:50 +0000
Message-ID: <564645.patch.0c6c47c9f60a@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/0c6c47c9f60a5169ce92d42901336fa03452493d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speedtest/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sp/speedtest/package.nix b/pkgs/by-name/sp/speedtest/package.nix
index df2999ffe049..0e54f0552194 100644
--- a/pkgs/by-name/sp/speedtest/package.nix
+++ b/pkgs/by-name/sp/speedtest/package.nix
@@ -32,8 +32,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "run_command('git', 'describe', '--tags', check: false).stdout().strip()" "'v${finalAttrs.version}'"
   '';
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     appstream-glib
     blueprint-compiler
