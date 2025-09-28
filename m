From: "Riccardo Mazzarini" <me@noib3.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-collector-builder: 0.135.0 -> 0.136.0
Date: Sun, 28 Sep 2025 00:33:28 +0000
Message-ID: <446797.patch.97da3e79a25d@nixpkgs.nixlore.dev>
In-Reply-To: <446797@nixpkgs.nixlore.dev>
References: <446797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446797/commits/97da3e79a25d07f7fbc8fb438c5843f7fd6e4e50
X-GitHub-Login: noib3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentelemetry-collector/builder.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/builder.nix b/pkgs/tools/misc/opentelemetry-collector/builder.nix
index 96b4137481a1..8b4c73df9639 100644
--- a/pkgs/tools/misc/opentelemetry-collector/builder.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/builder.nix
@@ -7,17 +7,17 @@ buildGoModule rec {
   pname = "ocb";
   # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
   # whenever that version changes.
-  version = "0.135.0";
+  version = "0.136.0";
 
   src = fetchFromGitHub {
     owner = "open-telemetry";
     repo = "opentelemetry-collector";
     rev = "cmd/builder/v${version}";
-    hash = "sha256-ntRWAYbVbtZBqewXx4+YCZspRr+wSE2iGgmH8PEfj5o=";
+    hash = "sha256-crVOvFPzaIrQ9Ib19WCLJ1AkbISZ3zplj5lRPw3nYIg=";
   };
 
   sourceRoot = "${src.name}/cmd/builder";
-  vendorHash = "sha256-my52TJ2D9RXbIqSaY4PHwrYVd93dXXeg/srXHt1jcoI=";
+  vendorHash = "sha256-FFip/IeufYlboMQg+kUQwcxHlPLgfGSt3yB8oGN14ls=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
