From: "lambda-mike" <61136584+lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] 3proxy: add cpe metadata
Date: Mon, 28 Sep 2026 10:47:07 +0000
Message-ID: <567827.patch.58e1bcc6a2c2@nixpkgs.nixlore.dev>
In-Reply-To: <567827@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827/commits/58e1bcc6a2c2b8b1ca1886444487525952527d60
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3proxy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index 58031c66fc51..daf6746a2fc2 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -48,5 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ misuzu ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "3proxy" finalAttrs.version;
   };
 })
