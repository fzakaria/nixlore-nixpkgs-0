From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ledger-web: remove peterhoeg as maintainer
Date: Tue, 02 Dec 2025 22:24:09 +0000
Message-ID: <467293.patch.a09696fd573b@nixpkgs.nixlore.dev>
In-Reply-To: <467293@nixpkgs.nixlore.dev>
References: <467293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467293/commits/a09696fd573b87a144a7968d8479acf37a0f4200
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per https://github.com/NixOS/nixpkgs/pull/466681#issuecomment-3598549721.

(cherry picked from commit 8e36bd1b438cff693eb7a278ce81e4f29981dc94)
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
