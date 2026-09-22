From: "Eric Wolf" <robo-eric@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/fail2ban: add Deric-W to maintainers
Date: Tue, 22 Sep 2026 08:07:18 +0000
Message-ID: <565770.patch.9322bfabbc36@nixpkgs.nixlore.dev>
In-Reply-To: <565770@nixpkgs.nixlore.dev>
References: <565770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565770/commits/9322bfabbc36a4c06bfc34691e9a8589b4c0e20d
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/fail2ban.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
index 95e16395abaa..9f069c51276b 100644
--- a/nixos/modules/services/security/fail2ban.nix
+++ b/nixos/modules/services/security/fail2ban.nix
@@ -92,6 +92,8 @@ in
     )
   ];
 
+  meta.maintainers = pkgs.fail2ban.meta.maintainers;
+
   ###### interface
 
   options = {
