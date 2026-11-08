From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/59] python3Packages.toktok-rs: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:23:02 +0000
Message-ID: <584769.patch.6e2ea7471697@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/6e2ea74716979fefea0254374f8a2ea535651327
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/toktok-rs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/toktok-rs/default.nix b/pkgs/development/python-modules/toktok-rs/default.nix
index 6ecf7da78d10..49ed5bdc45eb 100644
--- a/pkgs/development/python-modules/toktok-rs/default.nix
+++ b/pkgs/development/python-modules/toktok-rs/default.nix
@@ -14,7 +14,6 @@ buildPythonPackage (finalAttrs: {
   pname = "toktok-rs";
   version = "0.3.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "vectorize-io";
