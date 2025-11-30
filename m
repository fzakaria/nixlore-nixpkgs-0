From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledger-web: remove peterhoeg as maintainer
Date: Sun, 30 Nov 2025 22:47:03 +0000
Message-ID: <466681.patch.8e36bd1b438c@nixpkgs.nixlore.dev>
In-Reply-To: <466681@nixpkgs.nixlore.dev>
References: <466681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466681/commits/8e36bd1b438cff693eb7a278ce81e4f29981dc94
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/466681#issuecomment-3598549721.
---
 pkgs/by-name/le/ledger-web/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/le/ledger-web/package.nix b/pkgs/by-name/le/ledger-web/package.nix
index 7a088944fb26..21efff5a4e29 100644
--- a/pkgs/by-name/le/ledger-web/package.nix
+++ b/pkgs/by-name/le/ledger-web/package.nix
@@ -26,7 +26,6 @@ bundlerApp {
     homepage = "https://github.com/peterkeen/ledger-web";
     license = licenses.mit;
     maintainers = with maintainers; [
-      peterhoeg
       manveru
       nicknovitski
     ];
