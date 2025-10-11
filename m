From: "Alex Krantz" <alex@krantz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authentik: update aarch64 hash
Date: Sat, 11 Oct 2025 22:13:34 +0000
Message-ID: <451154.patch.3491559ed81d@nixpkgs.nixlore.dev>
In-Reply-To: <451154@nixpkgs.nixlore.dev>
References: <451154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451154/commits/3491559ed81df2e405f4167bb8f6021e469234a3
X-GitHub-Login: akrantz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authentik/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index b44ee3e033ac..d9a8783ab369 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -48,7 +48,7 @@ let
 
     outputHash =
       {
-        "aarch64-linux" = "sha256-92UFGgYLmtN13hW0/BV0gJa6ImrVyn+zRpDp5KeRRhs=";
+        "aarch64-linux" = "sha256-fa/WGRb4lWSXMqBmGhCd+N2fZr1YZKsskr3Oowp8gRE=";
         "x86_64-linux" = "sha256-jVi+pgcz96Dj25T4e/s+SHqsZfonzXs1WZYe0lCI48Q=";
       }
       .${stdenvNoCC.hostPlatform.system} or (throw "authentik-website-deps: unsupported host platform");
