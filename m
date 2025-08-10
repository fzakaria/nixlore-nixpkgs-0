From: "Kate" <kate@tempergate.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Update package.nix
Date: Sun, 10 Aug 2025 05:33:49 +0000
Message-ID: <432441.patch.0549bd6479cf@nixpkgs.nixlore.dev>
In-Reply-To: <432441@nixpkgs.nixlore.dev>
References: <432441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432441/commits/0549bd6479cf89d2c6c740cc6185a76641737f0b
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PCRE is no longer needed as a dependency for 2.6.5
---
 pkgs/by-name/fa/far2l/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
index 22c4ee27f6fa..f959d10c2a27 100644
--- a/pkgs/by-name/fa/far2l/package.nix
+++ b/pkgs/by-name/fa/far2l/package.nix
@@ -30,7 +30,6 @@
   libxml2,
   withMultiArc ? true,
   libarchive,
-  pcre,
   withNetRocks ? true,
   openssl,
   libssh,
