From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sbom-tool: enable strictDeps
Date: Fri, 30 Oct 2026 21:15:17 +0000
Message-ID: <581139.patch.65e952c28122@nixpkgs.nixlore.dev>
In-Reply-To: <581139@nixpkgs.nixlore.dev>
References: <581139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581139/commits/65e952c28122a6019089421d51162f3677781615
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sbom-tool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sb/sbom-tool/package.nix b/pkgs/by-name/sb/sbom-tool/package.nix
index 2def70616ca8..76fd3e461284 100644
--- a/pkgs/by-name/sb/sbom-tool/package.nix
+++ b/pkgs/by-name/sb/sbom-tool/package.nix
@@ -18,6 +18,8 @@ buildDotnetModule rec {
     hash = "sha256-1PPNMen5j5/Uz9JXe/e3vHz6jo56xWzfBexx4LPBmuQ=";
   };
 
+  strictDeps = true;
+
   projectFile = "src/Microsoft.Sbom.Tool/Microsoft.Sbom.Tool.csproj";
   nugetDeps = ./deps.json;
 
