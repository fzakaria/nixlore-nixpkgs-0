From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] flake-systems: add cygwin
Date: Tue, 30 Sep 2025 16:24:34 +0000
Message-ID: <447520.patch.932af9951732@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/932af9951732b406750df84e8f0ed2e55361d761
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/flake-systems.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/flake-systems.nix b/lib/systems/flake-systems.nix
index 851dc1af7181..050551bff594 100644
--- a/lib/systems/flake-systems.nix
+++ b/lib/systems/flake-systems.nix
@@ -25,4 +25,5 @@
   "powerpc64le-linux"
   "riscv64-linux"
   "x86_64-freebsd"
+  "x86_64-cygwin"
 ]
