From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] integrity-scrub: provide meta.mainProgram
Date: Thu, 23 Oct 2025 13:43:26 +0000
Message-ID: <454905.patch.337378e8fc5f@nixpkgs.nixlore.dev>
In-Reply-To: <454905@nixpkgs.nixlore.dev>
References: <454905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454905/commits/337378e8fc5f69e439fc353460ae4ece07978387
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/integrity-scrub/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/in/integrity-scrub/package.nix b/pkgs/by-name/in/integrity-scrub/package.nix
index 51ebd8da0602..b0c3d68fe774 100644
--- a/pkgs/by-name/in/integrity-scrub/package.nix
+++ b/pkgs/by-name/in/integrity-scrub/package.nix
@@ -34,5 +34,6 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [ mvs ];
     platforms = lib.platforms.linux;
+    mainProgram = "integrity-scrub";
   };
 }
