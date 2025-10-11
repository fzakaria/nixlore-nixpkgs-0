From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rvvm: Add dramforever to maintainers
Date: Sat, 11 Oct 2025 07:08:12 +0000
Message-ID: <450920.patch.7f3beb8cfd8c@nixpkgs.nixlore.dev>
In-Reply-To: <450920@nixpkgs.nixlore.dev>
References: <450920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450920/commits/7f3beb8cfd8cea29cb117bd19e6fb21e9fc43559
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rv/rvvm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
index d57267485766..d0610772eaf2 100644
--- a/pkgs/by-name/rv/rvvm/package.nix
+++ b/pkgs/by-name/rv/rvvm/package.nix
@@ -64,7 +64,10 @@ stdenv.mkDerivation rec {
       mpl20
     ];
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ kamillaova ];
+    maintainers = with maintainers; [
+      dramforever
+      kamillaova
+    ];
     mainProgram = "rvvm";
   };
 }
