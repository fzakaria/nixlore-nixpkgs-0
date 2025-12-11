From: "Stefan Zabka" <stefan.zabka@camunda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] camunda-modeler: add vringar as maintainer
Date: Thu, 11 Dec 2025 11:27:05 +0000
Message-ID: <469873.patch.4590b92a8ed3@nixpkgs.nixlore.dev>
In-Reply-To: <469873@nixpkgs.nixlore.dev>
References: <469873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469873/commits/4590b92a8ed3f026270fadbc0e505206974f79e3
X-GitHub-Login: vringar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/camunda-modeler/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/camunda-modeler/package.nix b/pkgs/by-name/ca/camunda-modeler/package.nix
index 35836de9ef3f..78a176edce79 100644
--- a/pkgs/by-name/ca/camunda-modeler/package.nix
+++ b/pkgs/by-name/ca/camunda-modeler/package.nix
@@ -77,6 +77,7 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/camunda/camunda-modeler";
     description = "Integrated modeling solution for BPMN, DMN and Forms based on bpmn.io";
     teams = [ lib.teams.wdz ];
+    maintainers = with lib.maintainers; [ vringar ];
     license = lib.licenses.mit;
     inherit (electron.meta) platforms;
     mainProgram = "camunda-modeler";
