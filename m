From: "shutdaun" <rostics@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tcprelay: fix mainProgram name
Date: Wed, 06 May 2026 19:36:44 +0000
Message-ID: <517418.patch.28515a1f67a7@nixpkgs.nixlore.dev>
In-Reply-To: <517418@nixpkgs.nixlore.dev>
References: <517418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517418/commits/28515a1f67a7e1a3580f99b1b380afcce2033792
X-GitHub-Login: shutdaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcprelay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tc/tcprelay/package.nix b/pkgs/by-name/tc/tcprelay/package.nix
index 66e9d4ab7a9a..74a37387e02f 100644
--- a/pkgs/by-name/tc/tcprelay/package.nix
+++ b/pkgs/by-name/tc/tcprelay/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://gitlab.com/overhead/tcp-relay/-/blob/main/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ shutdaun ];
-    mainProgram = "tcprelay";
+    mainProgram = "tcp-relay";
     platforms = platforms.linux;
   };
 })
