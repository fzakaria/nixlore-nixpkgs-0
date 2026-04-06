From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tunnelgraf: relax wcwidth
Date: Mon, 06 Apr 2026 17:03:32 +0000
Message-ID: <507319.patch.737c613aae1e@nixpkgs.nixlore.dev>
In-Reply-To: <507319@nixpkgs.nixlore.dev>
References: <507319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507319/commits/737c613aae1e89020c94d2408cde0fbd69c7cd6c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tunnelgraf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tu/tunnelgraf/package.nix b/pkgs/by-name/tu/tunnelgraf/package.nix
index 254bffb5859d..ca5be266e658 100644
--- a/pkgs/by-name/tu/tunnelgraf/package.nix
+++ b/pkgs/by-name/tu/tunnelgraf/package.nix
@@ -40,6 +40,7 @@ py.pkgs.buildPythonApplication rec {
     "psutil"
     "pydantic"
     "python-hosts"
+    "wcwidth"
   ];
 
   build-system = with py.pkgs; [ hatchling ];
