From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matlab-language-server: 1.3.12 -> 1.3.13
Date: Tue, 28 Jul 2026 21:55:53 +0000
Message-ID: <546842.patch.51ba467f3d2b@nixpkgs.nixlore.dev>
In-Reply-To: <546842@nixpkgs.nixlore.dev>
References: <546842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546842/commits/51ba467f3d2b83c93aa2ba733df6c62b6e3ae2a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matlab-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matlab-language-server/package.nix b/pkgs/by-name/ma/matlab-language-server/package.nix
index ff77f8ba723f..f4a12d0b4f1d 100644
--- a/pkgs/by-name/ma/matlab-language-server/package.nix
+++ b/pkgs/by-name/ma/matlab-language-server/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matlab-language-server";
-  version = "1.3.12";
+  version = "1.3.13";
 
   src = fetchFromGitHub {
     owner = "mathworks";
     repo = "matlab-language-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+0aVg5SesV8zOndRLTpz3WwLW32GxLLVlMcWj46vVIM=";
+    hash = "sha256-02XMSegfWwiQCQc5a9MCD8S136NE4q6Xmb4Bv1u3s8A=";
   };
 
-  npmDepsHash = "sha256-SQtUgX3yNXwUxZxPvNdYAtLBAu++2DiAx301X0LnAQo=";
+  npmDepsHash = "sha256-2KaCp0Hn+CfsiqQcbNZow7RDPc81zHJW4tcJDLUAzY0=";
 
   npmBuildScript = "package";
 
