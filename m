From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/run0: adopt by zimward, grimmauld, kuflierl
Date: Sun, 14 Jun 2026 15:31:02 +0000
Message-ID: <531696.patch.2266840d7cc7@nixpkgs.nixlore.dev>
In-Reply-To: <531696@nixpkgs.nixlore.dev>
References: <531696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531696/commits/2266840d7cc745b9fad9c6bf44010a85da06a54c
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/run0.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/security/run0.nix b/nixos/modules/security/run0.nix
index 6aa7f9ad3155..29e2a956b015 100644
--- a/nixos/modules/security/run0.nix
+++ b/nixos/modules/security/run0.nix
@@ -77,4 +77,12 @@ in
       environment.systemPackages = lib.optional cfg.enableSudoAlias sudoAlias;
     })
   ];
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      zimward
+      grimmauld
+      kuflierl
+    ];
+  };
 }
