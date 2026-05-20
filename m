From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fail2ban: set __structuredAttrs & strictDeps
Date: Wed, 20 May 2026 21:00:14 +0000
Message-ID: <522379.patch.1c3dae95727a@nixpkgs.nixlore.dev>
In-Reply-To: <522379@nixpkgs.nixlore.dev>
References: <522379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522379/commits/1c3dae95727acb512959ecd634fe2be17dfcc5cc
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fail2ban/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index 1060a01ea898..d881ad906524 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -13,6 +13,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "1.1.0";
   pyproject = true;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "fail2ban";
     repo = "fail2ban";
