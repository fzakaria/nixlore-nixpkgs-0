From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: fix build
Date: Fri, 13 Nov 2026 11:55:12 +0000
Message-ID: <587632.patch.c7e45f65a8e6@nixpkgs.nixlore.dev>
In-Reply-To: <587632@nixpkgs.nixlore.dev>
References: <587632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587632/commits/c7e45f65a8e625d8f1494b7a86bff006f6e262d7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 29a6cc6e307b..f2027eab411e 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -96,6 +96,8 @@ let
         ];
       });
       lsprotocol = self.lsprotocol_2023;
+      # vectorcode requires mcp<2.0.0
+      mcp = self.mcp_1;
       pygls = self.pygls_1;
     };
   };
