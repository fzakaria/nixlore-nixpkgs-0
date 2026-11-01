From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] evebox: unbreak on darwin
Date: Sun, 01 Nov 2026 21:41:37 +0000
Message-ID: <581957.patch.189d662b418f@nixpkgs.nixlore.dev>
In-Reply-To: <581957@nixpkgs.nixlore.dev>
References: <581957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581957/commits/189d662b418fae1bbe030bd19f055d868f352ef9
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evebox/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ev/evebox/package.nix b/pkgs/by-name/ev/evebox/package.nix
index d666bc9398d7..298763fafdb6 100644
--- a/pkgs/by-name/ev/evebox/package.nix
+++ b/pkgs/by-name/ev/evebox/package.nix
@@ -24,6 +24,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/jasonish/evebox/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felbinger ];
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
