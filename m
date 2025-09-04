From: "Vinicius Deolindo" <vwvw.ini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendgmail: add a `mainProgram` entry
Date: Thu, 04 Sep 2025 22:19:32 +0000
Message-ID: <440264.patch.1400b43eb7ed@nixpkgs.nixlore.dev>
In-Reply-To: <440264@nixpkgs.nixlore.dev>
References: <440264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440264/commits/1400b43eb7ed46a7ca6e3c39b09d9fd23a636473
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sendgmail/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/sendgmail/package.nix b/pkgs/by-name/se/sendgmail/package.nix
index b735fd70c96c..11b38387fae3 100644
--- a/pkgs/by-name/se/sendgmail/package.nix
+++ b/pkgs/by-name/se/sendgmail/package.nix
@@ -27,5 +27,6 @@ buildGoModule {
     maintainers = [ lib.maintainers.samw ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
+    mainProgram = "sendgmail";
   };
 }
