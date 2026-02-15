From: "Alba Mendez" <me@alba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] readpe: satisfy nixpkgs-vet
Date: Sun, 15 Feb 2026 18:14:17 +0000
Message-ID: <490775.patch.96fda7214a04@nixpkgs.nixlore.dev>
In-Reply-To: <490775@nixpkgs.nixlore.dev>
References: <490775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490775/commits/96fda7214a045e0979c9097f648f27d1e402c054
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some rudimentary testing, all good
---
 pkgs/by-name/re/readpe/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/re/readpe/package.nix b/pkgs/by-name/re/readpe/package.nix
index bc1db4f0f4f7..fb533baee959 100644
--- a/pkgs/by-name/re/readpe/package.nix
+++ b/pkgs/by-name/re/readpe/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-e9omL/HSlzBkJSUnjw271hmXGhasZlWw9X8P8ohoRi0=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ openssl ];
 
   enableParallelBuilding = true;
