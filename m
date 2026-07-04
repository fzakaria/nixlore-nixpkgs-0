From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.scx: remove cscheds
Date: Sat, 04 Jul 2026 12:25:26 +0000
Message-ID: <538359.patch.9bb5c308eb06@nixpkgs.nixlore.dev>
In-Reply-To: <538359@nixpkgs.nixlore.dev>
References: <538359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538359/commits/9bb5c308eb06d0f5e03d0d055a6fa8cc75d0596a
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are pretty much unmaintained, and only serves as examples, it makes
little sense to test them.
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
