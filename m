From: "Ravi Peters" <r.y.peters@tudelft.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove cgal_5 alias since it is a real package now
Date: Fri, 22 Aug 2025 10:23:49 +0000
Message-ID: <435845.patch.f976d52c0131@nixpkgs.nixlore.dev>
In-Reply-To: <435845@nixpkgs.nixlore.dev>
References: <435845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435845/commits/f976d52c0131ac66c04d879c0c17a0fd8940f883
X-GitHub-Login: Ylannl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c98e3bcd08be..19f5a0cdd10d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -583,7 +583,7 @@ mapAliases {
   centerim = throw "centerim has been removed due to upstream disappearing"; # Added 2025-04-18
   certmgr-selfsigned = certmgr; # Added 2023-11-30
   cgal_4 = throw "cgal_4 has been removed as it is obsolete use cgal instead"; # Added 2024-12-30
-  cgal_5 = cgal; # Added 2024-12-30
+
   challenger = taler-challenger; # Added 2024-09-04
   check_smartmon = nagiosPlugins.check_smartmon; # Added 2024-05-03
   check_systemd = nagiosPlugins.check_systemd; # Added 2024-05-03
