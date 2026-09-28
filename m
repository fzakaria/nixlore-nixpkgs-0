From: "lambda-mike" <61136584+lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] a2ps: add cpe metadata
Date: Mon, 28 Sep 2026 10:47:08 +0000
Message-ID: <567827.patch.46b4a7cffc79@nixpkgs.nixlore.dev>
In-Reply-To: <567827@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827/commits/46b4a7cffc79bb6f7ac62952c07b31389cadf9ee
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/a2/a2ps/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/a2/a2ps/package.nix b/pkgs/by-name/a2/a2ps/package.nix
index 9a8383ac4132..3932dd0b1821 100644
--- a/pkgs/by-name/a2/a2ps/package.nix
+++ b/pkgs/by-name/a2/a2ps/package.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ bennofs ];
     platforms = lib.platforms.unix;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
   };
 })
