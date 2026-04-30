From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/mosh: add self as maintainer
Date: Thu, 30 Apr 2026 13:39:35 +0000
Message-ID: <515070.patch.c9a0c89387f2@nixpkgs.nixlore.dev>
In-Reply-To: <515070@nixpkgs.nixlore.dev>
References: <515070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515070/commits/c9a0c89387f237e837a535bd24e4dfc5b9447f57
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/mosh.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
index dfde668f59ac..e31a2f55175f 100644
--- a/nixos/modules/programs/mosh.nix
+++ b/nixos/modules/programs/mosh.nix
@@ -45,4 +45,6 @@ in
       };
     };
   };
+
+  meta.maintainers = [ lib.maintainers.me-and ];
 }
