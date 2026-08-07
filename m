From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] bonfire: resolve xla.deps hash mismatch to match ofborg's
Date: Fri, 07 Aug 2026 02:46:08 +0000
Message-ID: <550073.patch.73d0dcccec65@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/73d0dcccec653ea0472cc4c64139011f7c23a4b0
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bonfire/deps/xla/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bonfire/deps/xla/default.nix b/pkgs/by-name/bo/bonfire/deps/xla/default.nix
index 9e123c4b381c..ff193b9c4798 100644
--- a/pkgs/by-name/bo/bonfire/deps/xla/default.nix
+++ b/pkgs/by-name/bo/bonfire/deps/xla/default.nix
@@ -71,7 +71,7 @@ buildBazelPackage {
     sha256 =
       {
         # Warning(reproducibility): ofborg's hash, can't reproduce it on makemake.ngi.nixos.org
-        x86_64-linux = "sha256-tkY+EjmrCHvz/MRLN/uFgcnzarLjSP8mHl7+kdcGkNE=";
+        x86_64-linux = "sha256-4OZp7k6dLyt9APNMzCAkH0t8eDXpik9A9nsXcllRgLU=";
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
     inherit (xla.deps)
