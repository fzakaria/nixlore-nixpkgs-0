From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.NetMQTTSimple: add myself as maintainer
Date: Mon, 07 Dec 2026 18:15:52 +0000
Message-ID: <598862.patch.3f0df28b1019@nixpkgs.nixlore.dev>
In-Reply-To: <598862@nixpkgs.nixlore.dev>
References: <598862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598862/commits/3f0df28b101915e30c71c486cc8d0c470c5d0c53
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index b83421e06cb9..5ef656538f66 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26294,6 +26294,7 @@ with self;
         artistic1
         gpl1Plus
       ];
+      maintainers = with lib.maintainers; [ polyfloyd ];
     };
   };
 
