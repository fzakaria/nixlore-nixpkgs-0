From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ntpd-rs: fix documentation link
Date: Wed, 04 Nov 2026 14:49:02 +0000
Message-ID: <583202.patch.3c9c1afd8397@nixpkgs.nixlore.dev>
In-Reply-To: <583202@nixpkgs.nixlore.dev>
References: <583202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583202/commits/3c9c1afd8397fa6d209b3c34617b50090814c0b6
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/ntpd-rs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntp/ntpd-rs.nix b/nixos/modules/services/networking/ntp/ntpd-rs.nix
index d68b7762805e..d0d2ae0c340a 100644
--- a/nixos/modules/services/networking/ntp/ntpd-rs.nix
+++ b/nixos/modules/services/networking/ntp/ntpd-rs.nix
@@ -44,7 +44,7 @@ in
       description = ''
         Settings to write to {file}`ntp.toml`
 
-        See <https://docs.ntpd-rs.pendulum-project.org/man/ntp.toml.5>
+        See <https://docs.ntpd-rs.pendulum-project.org/latest/man/ntp.toml.5/>
         for more information about available options.
       '';
     };
