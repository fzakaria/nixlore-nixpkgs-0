From: "Saygo" <saygo.mail@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vis: add mainProgram
Date: Fri, 14 Nov 2025 12:48:25 +0000
Message-ID: <461557.patch.e47eba35a760@nixpkgs.nixlore.dev>
In-Reply-To: <461557@nixpkgs.nixlore.dev>
References: <461557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461557/commits/e47eba35a760f247b53b2a33c8183ba6f45fe0a4
X-GitHub-Login: saygo-png
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vis/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vis/package.nix b/pkgs/by-name/vi/vis/package.nix
index a647e882e961..c848797dac0d 100644
--- a/pkgs/by-name/vi/vis/package.nix
+++ b/pkgs/by-name/vi/vis/package.nix
@@ -81,5 +81,6 @@ stdenv.mkDerivation rec {
     license = licenses.isc;
     maintainers = with maintainers; [ ramkromberg ];
     platforms = platforms.unix;
+    mainProgram = "vis";
   };
 }
