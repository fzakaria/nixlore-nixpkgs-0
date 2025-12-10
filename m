From: "Cameron Dart" <8763518+SkamDart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_buildkite-agent:_3.89.0_=E2=86=92_3.114.1?=
Date: Wed, 10 Dec 2025 08:09:31 +0000
Message-ID: <469524.patch.7b6891b2853c@nixpkgs.nixlore.dev>
In-Reply-To: <469524@nixpkgs.nixlore.dev>
References: <469524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469524/commits/7b6891b2853c9b000e077db2bc62d86fcd3dc360
X-GitHub-Login: SkamDart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
index 4af365c8d316..ce1c355f0fdf 100644
--- a/pkgs/by-name/bu/buildkite-agent/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent/package.nix
@@ -14,16 +14,16 @@
 }:
 buildGoModule rec {
   pname = "buildkite-agent";
-  version = "3.89.0";
+  version = "3.114.1";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "agent";
     rev = "v${version}";
-    hash = "sha256-5COo5vXecXLhYAy3bcaYvmluFdfEKGgiTbhat8T3AV8=";
+    hash = "sha256-M0SUJ+oVeioGsuCqfFkqc7/Eb+KLFXJU3qXlxELSpo0=";
   };
 
-  vendorHash = "sha256-iYc/TWiUFdlgoGB4r/L28yhwQG7g+tBG8usB77JJncM=";
+  vendorHash = "sha256-fCjiZoorY/KDUb5xk4EKnKDOGF/sFvMlIHoz1UkYhe8=";
 
   postPatch = ''
     substituteInPlace clicommand/agent_start.go --replace /bin/bash ${bash}/bin/bash
