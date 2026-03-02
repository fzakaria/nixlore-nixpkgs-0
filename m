From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/maintainer-list: reformat example
Date: Mon, 02 Mar 2026 15:05:38 +0000
Message-ID: <495864.patch.6d32e7e82467@nixpkgs.nixlore.dev>
In-Reply-To: <495864@nixpkgs.nixlore.dev>
References: <495864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495864/commits/6d32e7e824670cb36b46e1e64687e4f308d29e3c
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The maintainer list got reformatted using nixfmt in #320651. This
changed the formatting of PGP fingerprints list. The commented example
retains the old formatting however, which has been fixed in this commit.
---
 maintainers/maintainer-list.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 97e68fa9c412..f36120570a5a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10,9 +10,7 @@
      # Optional
      email = "address@example.org";
      matrix = "@user:example.org";
-     keys = [{
-       fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333";
-     }];
+     keys = [ { fingerprint = "AAAA BBBB CCCC DDDD EEEE  FFFF 0000 1111 2222 3333"; } ];
    };
    ```
 
