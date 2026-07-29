From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.scx: remove cscheds
Date: Wed, 29 Jul 2026 07:32:26 +0000
Message-ID: <546998.patch.3f4242c1d80a@nixpkgs.nixlore.dev>
In-Reply-To: <546998@nixpkgs.nixlore.dev>
References: <546998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546998/commits/3f4242c1d80a474b6cc40d9cf2a94f1d7032a84a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are pretty much unmaintained, and only serves as examples, it makes
little sense to test them.

(cherry picked from commit 9bb5c308eb06d0f5e03d0d055a6fa8cc75d0596a)
---
 nixos/tests/scx/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
index 6865390737f8..d765159604fb 100644
--- a/nixos/tests/scx/default.nix
+++ b/nixos/tests/scx/default.nix
@@ -15,14 +15,11 @@
       bpfland.configuration.services.scx.scheduler = "scx_bpfland";
       cosmos.configuration.services.scx.scheduler = "scx_cosmos";
       flash.configuration.services.scx.scheduler = "scx_flash";
-      flatcg.configuration.services.scx.scheduler = "scx_flatcg";
       lavd.configuration.services.scx.scheduler = "scx_lavd";
-      nest.configuration.services.scx.scheduler = "scx_nest";
       p2dq.configuration.services.scx.scheduler = "scx_p2dq";
       rlfifo.configuration.services.scx.scheduler = "scx_rlfifo";
       rustland.configuration.services.scx.scheduler = "scx_rustland";
       rusty.configuration.services.scx.scheduler = "scx_rusty";
-      simple.configuration.services.scx.scheduler = "scx_simple";
     };
   };
 
@@ -32,14 +29,11 @@
       "bpfland",
       "cosmos",
       "flash",
-      "flatcg",
       "lavd",
-      "nest",
       "p2dq",
       "rlfifo",
       "rustland",
       "rusty",
-      "simple"
     ]
 
     def activate_specialisation(name: str):
