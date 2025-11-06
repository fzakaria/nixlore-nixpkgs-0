From: "andreashgk" <andreas@hgk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] iroh: add myself as maintainer
Date: Thu, 06 Nov 2025 12:47:55 +0000
Message-ID: <459138.patch.fb2d5a35cc66@nixpkgs.nixlore.dev>
In-Reply-To: <459138@nixpkgs.nixlore.dev>
References: <459138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459138/commits/fb2d5a35cc6610e80fef9f680c6527be6ca49dc4
X-GitHub-Login: andreashgk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/iroh/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/iroh/default.nix b/pkgs/tools/networking/iroh/default.nix
index 6b52c8924dcf..4c64a485f4bf 100644
--- a/pkgs/tools/networking/iroh/default.nix
+++ b/pkgs/tools/networking/iroh/default.nix
@@ -38,7 +38,10 @@ let
           asl20
           mit
         ];
-        maintainers = with maintainers; [ cameronfyfe ];
+        maintainers = with maintainers; [
+          andreashgk
+          cameronfyfe
+        ];
         mainProgram = name;
       };
     };
