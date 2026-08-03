From: "OG_OXY" <ogoxy.yt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix(regreet): Use lib.mkDefault for Default Options.
Date: Mon, 03 Aug 2026 15:56:02 +0000
Message-ID: <548858.patch.250a6ff11d99@nixpkgs.nixlore.dev>
In-Reply-To: <548858@nixpkgs.nixlore.dev>
References: <548858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548858/commits/250a6ff11d994d5783066b0600f06b4164b74ce1
X-GitHub-Login: OG-OXY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/regreet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
index 2f980d225925..9cd91d916c66 100644
--- a/nixos/modules/services/display-managers/regreet.nix
+++ b/nixos/modules/services/display-managers/regreet.nix
@@ -203,4 +203,4 @@ in
       }
     ];
   };
-}
+}
\ No newline at end of file
