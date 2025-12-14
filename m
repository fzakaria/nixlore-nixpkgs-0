From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/rtkit: inherit maintainers from pkgs.rtkit.meta
Date: Sun, 14 Dec 2025 06:13:43 +0000
Message-ID: <470633.patch.ed4f4aa88f15@nixpkgs.nixlore.dev>
In-Reply-To: <470633@nixpkgs.nixlore.dev>
References: <470633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470633/commits/ed4f4aa88f15b10a027f4ba45a627edb3870e435
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/rtkit.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
index 3775991b5f26..61e4f8666fe7 100644
--- a/nixos/modules/security/rtkit.nix
+++ b/nixos/modules/security/rtkit.nix
@@ -95,4 +95,6 @@ in
     };
     users.groups.rtkit = { };
   };
+
+  meta = { inherit (pkgs.rtkit.meta) maintainers; };
 }
