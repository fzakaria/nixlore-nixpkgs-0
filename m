From: "Akshay Mankar" <axeman@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.bytezap: Jailbreak to support base 4.22
Date: Sun, 26 Jul 2026 17:10:28 +0000
Message-ID: <546007.patch.1ae532eb7703@nixpkgs.nixlore.dev>
In-Reply-To: <546007@nixpkgs.nixlore.dev>
References: <546007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546007/commits/1ae532eb77032fd285c6d87a1db855d7a05a3324
X-GitHub-Login: akshaymankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3514860674a7..ca842883fe8d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -316,6 +316,10 @@ with haskellLib;
   # https://github.com/berberman/arch-web/pull/20
   arch-web = doJailbreak super.arch-web;
 
+  # 2026-07-26: Allow base 4.22
+  # https://github.com/raehik/bytezap/pull/4
+  bytezap = doJailbreak super.bytezap;
+
   # network < 3.2.8
   # bound only required when running under WINE: https://github.com/haskell/network/issues/604
   iserv-proxy = doJailbreak super.iserv-proxy;
