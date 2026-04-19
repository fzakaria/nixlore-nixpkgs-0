From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxdraw: set strictDeps and __structuredAttrs
Date: Sun, 19 Apr 2026 21:11:21 +0000
Message-ID: <511558.patch.46da459cffeb@nixpkgs.nixlore.dev>
In-Reply-To: <511558@nixpkgs.nixlore.dev>
References: <511558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511558/commits/46da459cffebc5b951a7b6a0279e8d6483d337b7
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxdraw/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ox/oxdraw/package.nix b/pkgs/by-name/ox/oxdraw/package.nix
index d8fe85772f44..43a825783523 100644
--- a/pkgs/by-name/ox/oxdraw/package.nix
+++ b/pkgs/by-name/ox/oxdraw/package.nix
@@ -52,6 +52,9 @@ rustPlatform.buildRustPackage (
       hash = "sha256-2B0G5aWRtUvZiCsX1fOw6M2UhShZaDj11r/fXCemGVc=";
     };
 
+    strictDeps = true;
+    __structuredAttrs = true;
+
     cargoHash = "sha256-YedNESkXKbfl7FWea7VpDR+59b9WLtZ7GNcyJ7D9yPg=";
 
     nativeBuildInputs = [ pkg-config ];
