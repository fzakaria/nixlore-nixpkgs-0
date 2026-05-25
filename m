From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dfhack: fix hash
Date: Mon, 25 May 2026 12:52:12 +0000
Message-ID: <524001.patch.12272aedde17@nixpkgs.nixlore.dev>
In-Reply-To: <524001@nixpkgs.nixlore.dev>
References: <524001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524001/commits/12272aedde17f018a0df73cc062e6d2d4e6b2c0d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The provided hash was for -r1, not -r2, which didn't work if you didn't
have a FOD cached.
---
 pkgs/games/dwarf-fortress/df.lock.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/dwarf-fortress/df.lock.json b/pkgs/games/dwarf-fortress/df.lock.json
index 8ae54a7a5936..03bf7fd55d19 100644
--- a/pkgs/games/dwarf-fortress/df.lock.json
+++ b/pkgs/games/dwarf-fortress/df.lock.json
@@ -20,7 +20,7 @@
           "git": {
             "url": "https://github.com/DFHack/dfhack.git",
             "revision": "53.14-r2",
-            "outputHash": "sha256-UOmp84VoY/pam99T2ktAYH3N3cFMSIb9v8KOTZCof8U="
+            "outputHash": "sha256-8OvJ8NULgfR+S0kzOSmQvplhPT7wcxw02sRkG450ptE="
           },
           "xmlRev": "01aae95cacd98850e4f477c45a4b75f800bacecc"
         }
