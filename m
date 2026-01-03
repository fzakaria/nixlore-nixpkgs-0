From: "Lucy" <lucy@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildkite-agent: 3.89.0 -> 3.115.2
Date: Sat, 03 Jan 2026 03:32:46 +0000
Message-ID: <476488.patch.e500d1ff5cfb@nixpkgs.nixlore.dev>
In-Reply-To: <476488@nixpkgs.nixlore.dev>
References: <476488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476488/commits/e500d1ff5cfbe9c957e49dfb34dcb89c1d87a270
X-GitHub-Login: lesbianlucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildkite-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buildkite-agent/package.nix b/pkgs/by-name/bu/buildkite-agent/package.nix
index 1cfde8e7cbed..d92b73b706f1 100644
--- a/pkgs/by-name/bu/buildkite-agent/package.nix
+++ b/pkgs/by-name/bu/buildkite-agent/package.nix
@@ -14,16 +14,16 @@
 }:
 buildGoModule rec {
   pname = "buildkite-agent";
-  version = "3.89.0";
+  version = "3.115.2";
 
   src = fetchFromGitHub {
     owner = "buildkite";
     repo = "agent";
     rev = "v${version}";
-    hash = "sha256-5COo5vXecXLhYAy3bcaYvmluFdfEKGgiTbhat8T3AV8=";
+    hash = "sha256-GsBWMAkJ5pmsV3tPonPUbPisTp97ISHRC1T3AC1mYMU=";
   };
 
-  vendorHash = "sha256-iYc/TWiUFdlgoGB4r/L28yhwQG7g+tBG8usB77JJncM=";
+  vendorHash = "sha256-9dhia1g+KkVu4nl2EXlSL6Agp0QJFIceZYewWkqVrSw=";
 
   postPatch = ''
     substituteInPlace clicommand/agent_start.go --replace /bin/bash ${bash}/bin/bash
