From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waagent: 2.15.0.1 -> 2.3.17.1
Date: Sat, 13 Jun 2026 14:20:37 +0000
Message-ID: <531381.patch.c7553f074c2a@nixpkgs.nixlore.dev>
In-Reply-To: <531381@nixpkgs.nixlore.dev>
References: <531381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531381/commits/c7553f074c2a051cb7e6acfeab45b1b4fc3bb29f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waagent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 9332b3d5c426..d22595dcde90 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -15,14 +15,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "waagent";
-  version = "2.15.0.1";
+  version = "2.3.17.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Azure";
     repo = "WALinuxAgent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P+jxn0W8LaTxDcvKlWjCK1Z9X1l/jf1s41bO9N34N0Q=";
+    hash = "sha256-J78lb5BsOHmKXdVPMYD8mOqwcGs9TTCCHV2sW3nSc6U=";
   };
   patches = [
     # Suppress the following error when waagent tries to configure sshd:
