From: "Ivan Kovalev" <ivan4kovalev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/cloudflare-ddns: add maintainer to the module
Date: Sat, 22 Nov 2025 11:49:02 +0000
Message-ID: <463976.patch.a11c74512587@nixpkgs.nixlore.dev>
In-Reply-To: <463976@nixpkgs.nixlore.dev>
References: <463976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463976/commits/a11c74512587d16d7c3c0c361b694b90e0419d6a
X-GitHub-Login: shokerplz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cloudflare-ddns.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/cloudflare-ddns.nix b/nixos/modules/services/networking/cloudflare-ddns.nix
index bf9f36e94e96..dce267cce03b 100644
--- a/nixos/modules/services/networking/cloudflare-ddns.nix
+++ b/nixos/modules/services/networking/cloudflare-ddns.nix
@@ -324,4 +324,7 @@ in
       };
     };
   };
+  meta.maintainers = with lib.maintainers; [
+    shokerplz
+  ];
 }
