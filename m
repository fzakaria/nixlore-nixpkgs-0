From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types: Fix biggest/smallest supported int comment
Date: Wed, 13 May 2026 16:46:33 +0000
Message-ID: <519853.patch.1aa194748781@nixpkgs.nixlore.dev>
In-Reply-To: <519853@nixpkgs.nixlore.dev>
References: <519853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519853/commits/1aa1947487815288fa26f8b2f7cd0bf86bb20fb4
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/types.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index deee0135e6c4..5a42ada60d84 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -501,8 +501,8 @@ rec {
       };
       u8 = unsign 8 256;
       u16 = unsign 16 65536;
-      # the biggest int Nix accepts is 2^63 - 1 (9223372036854775808)
-      # the smallest int Nix accepts is -2^63 (-9223372036854775807)
+      # the biggest int Nix accepts is 2^63 - 1 (9223372036854775807)
+      # the smallest int Nix accepts is -2^63 (-9223372036854775808)
       u32 = unsign 32 4294967296;
       # u64 = unsign 64 18446744073709551616;
 
