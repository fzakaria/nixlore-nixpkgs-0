From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test
Date: Fri, 31 Oct 2025 09:28:51 +0000
Message-ID: <457193.patch.94c0c49a7349@nixpkgs.nixlore.dev>
In-Reply-To: <457193@nixpkgs.nixlore.dev>
References: <457193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457193/commits/94c0c49a7349b3cdb27863ec7ae56641d3055436
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/simple.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/simple.nix b/nixos/tests/simple.nix
index 3695f3ff9038..8fe3b08c96a9 100644
--- a/nixos/tests/simple.nix
+++ b/nixos/tests/simple.nix
@@ -13,6 +13,7 @@
 
   testScript = ''
     start_all()
+
     machine.wait_for_unit("multi-user.target")
     machine.shutdown()
   '';
