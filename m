From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove ethercrow
Date: Sun, 21 Jun 2026 14:13:11 +0000
Message-ID: <533930.patch.e13dd420564c@nixpkgs.nixlore.dev>
In-Reply-To: <533930@nixpkgs.nixlore.dev>
References: <533930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533930/commits/e13dd420564ca0df4c11d1a60e6d47ddb87be70a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 289e70f37b7513361b57c418aa2857b439609de5)
---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/tc/tcpkali/package.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ff085e25165..373994ddf551 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8371,12 +8371,6 @@
       { fingerprint = "2E51 F618 39D1 FA94 7A73  00C2 34C0 4305 D581 DBFE"; }
     ];
   };
-  ethercrow = {
-    email = "ethercrow@gmail.com";
-    github = "ethercrow";
-    githubId = 222467;
-    name = "Dmitry Ivanov";
-  };
   ethindp = {
     name = "Ethin Probst";
     email = "harlydavidsen@gmail.com";
diff --git a/pkgs/by-name/tc/tcpkali/package.nix b/pkgs/by-name/tc/tcpkali/package.nix
index 3641c698ac48..36fda7cc2238 100644
--- a/pkgs/by-name/tc/tcpkali/package.nix
+++ b/pkgs/by-name/tc/tcpkali/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd2;
     inherit (src.meta) homepage;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ethercrow ];
+    maintainers = [ ];
     mainProgram = "tcpkali";
   };
 }
