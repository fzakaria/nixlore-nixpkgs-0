From: "Antonis Kotronakis" <mail@akotro.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: remove tsidp subPackage
Date: Sat, 01 Nov 2025 20:35:14 +0000
Message-ID: <457628.patch.d9cd345131ad@nixpkgs.nixlore.dev>
In-Reply-To: <457628@nixpkgs.nixlore.dev>
References: <457628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457628/commits/d9cd345131adf02e062cf6629e232e1b4292d8a9
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailscale/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index d74d12f85971..d30baf57566a 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -55,7 +55,6 @@ buildGoModule (finalAttrs: {
     "cmd/derper"
     "cmd/derpprobe"
     "cmd/tailscaled"
-    "cmd/tsidp"
     "cmd/get-authkey"
   ];
 
