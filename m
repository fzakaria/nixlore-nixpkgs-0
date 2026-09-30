From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] rsyslog: specify meta.identifiers.cpeParts
Date: Wed, 30 Sep 2026 15:15:39 +0000
Message-ID: <568700.patch.08b6ea00ec61@nixpkgs.nixlore.dev>
In-Reply-To: <568700@nixpkgs.nixlore.dev>
References: <568700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568700/commits/08b6ea00ec61bea34d41320262ab1924c2cf7394
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsyslog/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index 23e80a74a6bb..86cf40e168f4 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -209,5 +209,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = [ ];
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "rsyslog" finalAttrs.version;
   };
 })
