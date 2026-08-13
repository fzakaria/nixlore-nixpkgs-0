From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] system-sendmail: tie version to nixpkgs release
Date: Thu, 13 Aug 2026 01:08:28 +0000
Message-ID: <552078.patch.698d7eca24a8@nixpkgs.nixlore.dev>
In-Reply-To: <552078@nixpkgs.nixlore.dev>
References: <552078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552078/commits/698d7eca24a86db6eded16086b8e41dab126573f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-sendmail/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sy/system-sendmail/package.nix b/pkgs/by-name/sy/system-sendmail/package.nix
index 04c71112f0e5..9774243bb7f5 100644
--- a/pkgs/by-name/sy/system-sendmail/package.nix
+++ b/pkgs/by-name/sy/system-sendmail/package.nix
@@ -5,7 +5,7 @@
 
 stdenv.mkDerivation {
   pname = "system-sendmail";
-  version = "1.0";
+  version = lib.trivial.release;
 
   src = ./sendmail.c;
 
