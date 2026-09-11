From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system-sendmail: add license
Date: Fri, 11 Sep 2026 01:34:44 +0000
Message-ID: <562069.patch.fe5e4482ccab@nixpkgs.nixlore.dev>
In-Reply-To: <562069@nixpkgs.nixlore.dev>
References: <562069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562069/commits/fe5e4482ccab24c68b3c5b3f10f2b212486cd4bb
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/system-sendmail/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
index b4c0fdefa780..b2e72bf547d3 100644
--- a/pkgs/servers/mail/system-sendmail/default.nix
+++ b/pkgs/servers/mail/system-sendmail/default.nix
@@ -42,5 +42,6 @@ stdenv.mkDerivation {
     '';
     platforms = lib.platforms.unix;
     mainProgram = "sendmail";
+    license = lib.licenses.mit;
   };
 }
