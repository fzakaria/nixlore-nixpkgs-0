From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/coredns: update vendorHash
Date: Sun, 08 Mar 2026 17:00:06 +0000
Message-ID: <497951.patch.676f0cc40c83@nixpkgs.nixlore.dev>
In-Reply-To: <497951@nixpkgs.nixlore.dev>
References: <497951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497951/commits/676f0cc40c830b93fca9b013f7d90365d365ec0c
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Must be updated every time CoreDNS is updated
---
 nixos/tests/coredns.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/coredns.nix b/nixos/tests/coredns.nix
index 7f0c8dc8da3a..9be6e79c2048 100644
--- a/nixos/tests/coredns.nix
+++ b/nixos/tests/coredns.nix
@@ -28,7 +28,7 @@
               position = "start-of-file";
             }
           ];
-          vendorHash = "sha256-dNxHpXkiqz7B/JhZdxfZluIHFVXILlSm3XtB+v/EoMY=";
+          vendorHash = "sha256-MGgFbglyW/1CMhT1b83ETH70gRkz89s/Gp4seR2g7xI=";
         };
       };
     };
