From: "killioiden" <derek.verduijn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fractal-renderer: added __structuredAttrs = true;
Date: Sat, 31 Oct 2026 02:04:34 +0000
Message-ID: <581226.patch.6f657ca5d89c@nixpkgs.nixlore.dev>
In-Reply-To: <581226@nixpkgs.nixlore.dev>
References: <581226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581226/commits/6f657ca5d89c0306931d3e98754ae9e22017cf6e
X-GitHub-Login: Definitely-Not-A-Dolphin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fractal-renderer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/fractal-renderer/package.nix b/pkgs/by-name/fr/fractal-renderer/package.nix
index 36c23ec5aa7b..59d812f89640 100644
--- a/pkgs/by-name/fr/fractal-renderer/package.nix
+++ b/pkgs/by-name/fr/fractal-renderer/package.nix
@@ -8,6 +8,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fractal-renderer";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "Definitely-Not-A-Dolphin";
     repo = "Fractal-Renderer";
