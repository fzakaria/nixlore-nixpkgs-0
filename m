From: "Roshan Kumar" <roshaen09@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ipmicfg: deprecate in favor of saa
Date: Tue, 14 Apr 2026 20:51:30 +0000
Message-ID: <510096.patch.9eb0fbe02261@nixpkgs.nixlore.dev>
In-Reply-To: <510096@nixpkgs.nixlore.dev>
References: <510096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510096/commits/9eb0fbe02261fbe33b6e6de3255706850086fbe1
X-GitHub-Login: youhaveme9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dd1cbe95997e..65eab2e719a1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -947,6 +947,7 @@ mapAliases {
   ipfs-migrator = throw "'ipfs-migrator' has been renamed to/replaced by 'kubo-migrator'"; # Converted to throw 2025-10-27
   ipfs-migrator-all-fs-repo-migrations = throw "'ipfs-migrator-all-fs-repo-migrations' has been renamed to/replaced by 'kubo-fs-repo-migrations'"; # Converted to throw 2025-10-27
   ipfs-migrator-unwrapped = throw "'ipfs-migrator-unwrapped' has been renamed to/replaced by 'kubo-migrator-unwrapped'"; # Converted to throw 2025-10-27
+  ipmicfg = warnAlias "'ipmicfg' has been renamed to/replaced by 'saa'" saa; # Added 2026-04-15
   ir.lv2 = ir-lv2; # Added 2025-09-37
   ircdHybrid = warnAlias "'ircdHybrid' has been renamed to 'ircd-hybrid'" ircd-hybrid; # Added 2026-02-08
   iroh = throw "iroh has been split into iroh-dns-server and iroh-relay"; # Added 2025-11-06
