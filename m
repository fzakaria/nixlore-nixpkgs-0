From: "Aras14HD" <aras@aras14.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/automx2: add aras14hd as maintainer
Date: Sat, 28 Nov 2026 11:59:41 +0000
Message-ID: <594550.patch.73c263c54e11@nixpkgs.nixlore.dev>
In-Reply-To: <594550@nixpkgs.nixlore.dev>
References: <594550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594550/commits/73c263c54e11eef7a456d814b44795c8d09190e2
X-GitHub-Login: Aras14HD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/automx2.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/mail/automx2.nix b/nixos/modules/services/mail/automx2.nix
index 1ba3c23afef0..5afc5fae352c 100644
--- a/nixos/modules/services/mail/automx2.nix
+++ b/nixos/modules/services/mail/automx2.nix
@@ -114,4 +114,10 @@ in
       };
     };
   };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      aras14hd
+    ];
+  };
 }
