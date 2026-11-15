From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gittuf: 0.15.0 -> 0.16.0
Date: Sun, 15 Nov 2026 14:34:04 +0000
Message-ID: <588613.patch.cce7a731263c@nixpkgs.nixlore.dev>
In-Reply-To: <588613@nixpkgs.nixlore.dev>
References: <588613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588613/commits/cce7a731263c67292a287684fa6ac90e2be41fc3
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5272c9aed5f4b7cc8ebb22f6b1caa04cf4af9366)
---
 pkgs/by-name/gi/gittuf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
index b20a034433b6..c64a299fcf94 100644
--- a/pkgs/by-name/gi/gittuf/package.nix
+++ b/pkgs/by-name/gi/gittuf/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gittuf";
-  version = "0.15.0";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "gittuf";
     repo = "gittuf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VWbM7y9XCs/pANJtPa3MDbDhuEtVQ97X5Cyo6yY0Rd8=";
+    hash = "sha256-DKtw10oer0INHh8JCdIRmrVQuPlCeOnAua6xsw7CEp0=";
   };
 
-  vendorHash = "sha256-VTfS0bLq7B037qmFABO5JDrV98zik5ycR4s6NZr3H4s=";
+  vendorHash = "sha256-xdpU2wJELRFHhaNOwdPFQa13FxE/g4yimEmMQCdCNmw=";
 
   ldflags = [ "-X github.com/gittuf/gittuf/internal/version.gitVersion=${finalAttrs.version}" ];
 
