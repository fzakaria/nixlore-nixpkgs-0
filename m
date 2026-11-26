From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.faraday-agent-parameters-types: 1.9.1 -> 1.10.0
Date: Thu, 26 Nov 2026 11:37:42 +0000
Message-ID: <593584.patch.984ace50729a@nixpkgs.nixlore.dev>
In-Reply-To: <593584@nixpkgs.nixlore.dev>
References: <593584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593584/commits/984ace50729a4d930d8cb981e3d79cdd89474295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/infobyte/faraday_agent_parameters_types/compare/1.9.1...1.10.0

Changelog: https://github.com/infobyte/faraday_agent_parameters_types/blob/1.10.0/CHANGELOG.md
---
 .../python-modules/faraday-agent-parameters-types/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix b/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
index 6f2a1f3d3678..2c9fbb70b500 100644
--- a/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
+++ b/pkgs/development/python-modules/faraday-agent-parameters-types/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "faraday-agent-parameters-types";
-  version = "1.9.1";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "infobyte";
     repo = "faraday_agent_parameters_types";
     tag = finalAttrs.version;
-    hash = "sha256-Oe/9/zKOoCLK3JHMacOhk2+d91MrhzkBTW3POoFm71M=";
+    hash = "sha256-jYIGIA/IMTZlYNjmcP1nYQJ3g3RRj7n6EMYceHJAH7o=";
   };
 
   pythonRelaxDeps = [
