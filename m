From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/48] python3Packages.pygments: enable structuredAttrs
Date: Mon, 27 Jul 2026 10:42:59 +0000
Message-ID: <546248.patch.08914ade31c6@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/08914ade31c6a6defed335281073aafc4436d08c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygments/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
index 352c0092a51a..6800974b42bf 100644
--- a/pkgs/development/python-modules/pygments/default.nix
+++ b/pkgs/development/python-modules/pygments/default.nix
@@ -45,6 +45,8 @@ let
       });
     };
 
+    __structuredAttrs = true;
+
     meta = {
       changelog = "https://github.com/pygments/pygments/releases/tag/${finalAttrs.version}";
       homepage = "https://pygments.org/";
