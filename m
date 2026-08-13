From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] system-sendmail: add h7x4 to `maintainers`
Date: Thu, 13 Aug 2026 01:08:29 +0000
Message-ID: <552078.patch.6f5c6848da1d@nixpkgs.nixlore.dev>
In-Reply-To: <552078@nixpkgs.nixlore.dev>
References: <552078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552078/commits/6f5c6848da1d9a5c50ab884e0b80eb08c0171d54
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-sendmail/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sy/system-sendmail/package.nix b/pkgs/by-name/sy/system-sendmail/package.nix
index 9774243bb7f5..f381a140846d 100644
--- a/pkgs/by-name/sy/system-sendmail/package.nix
+++ b/pkgs/by-name/sy/system-sendmail/package.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     priority = 10;
     mainProgram = "sendmail";
+    maintainers = with lib.maintainers; [ h7x4 ];
   };
 }
