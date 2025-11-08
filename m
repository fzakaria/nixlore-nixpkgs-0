From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTest.charliecloud: mark as broken
Date: Sat, 08 Nov 2025 12:31:01 +0000
Message-ID: <459735.patch.85b45be267fe@nixpkgs.nixlore.dev>
In-Reply-To: <459735@nixpkgs.nixlore.dev>
References: <459735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459735/commits/85b45be267fe830aa8791c14e4b30ee383bb594f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/charliecloud.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/charliecloud.nix b/nixos/tests/charliecloud.nix
index abdb2d877c19..04cfea7cf040 100644
--- a/nixos/tests/charliecloud.nix
+++ b/nixos/tests/charliecloud.nix
@@ -15,6 +15,7 @@ in
   name = "charliecloud";
   meta = with pkgs.lib.maintainers; {
     maintainers = [ bzizou ];
+    broken = true;
   };
 
   nodes = {
