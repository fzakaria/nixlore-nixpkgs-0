From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] firefox_decrypt: use nss_latest
Date: Mon, 23 Feb 2026 10:59:04 +0000
Message-ID: <493279.patch.dd7557f5c741@nixpkgs.nixlore.dev>
In-Reply-To: <493279@nixpkgs.nixlore.dev>
References: <493279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493279/commits/dd7557f5c7418ecf65542256a953c78b34c4e06e
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffe5a114f6e8..12b62c88cd7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6460,6 +6460,8 @@ with pkgs;
     fmt_12
     ;
 
+  firefox_decrypt = callPackage ../by-name/fi/firefox_decrypt/package.nix { nss = nss_latest; };
+
   fmt = fmt_12;
 
   freeipa = callPackage ../os-specific/linux/freeipa {
