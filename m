From: "zach" <zachshipko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extism-cli: remove myself as maintainer
Date: Thu, 20 Nov 2025 22:35:04 +0000
Message-ID: <463576.patch.4366a4cf42f2@nixpkgs.nixlore.dev>
In-Reply-To: <463576@nixpkgs.nixlore.dev>
References: <463576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463576/commits/4366a4cf42f2ee1af55bcdbac6e195b3202a490c
X-GitHub-Login: zshipko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extism-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ex/extism-cli/package.nix b/pkgs/by-name/ex/extism-cli/package.nix
index 3abf0ad527ea..5ac71d2c9bd2 100644
--- a/pkgs/by-name/ex/extism-cli/package.nix
+++ b/pkgs/by-name/ex/extism-cli/package.nix
@@ -36,7 +36,6 @@ buildGoModule rec {
     description = "Extism CLI is used to manage Extism installations";
     homepage = "https://github.com/extism/cli";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ zshipko ];
     mainProgram = "extism";
     platforms = platforms.all;
   };
