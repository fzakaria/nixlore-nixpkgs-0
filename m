From: "Marc Fournier" <marc.fournier@qoqa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] granted: 0.38.0 -> 0.39.0
Date: Sun, 29 Mar 2026 14:30:47 +0000
Message-ID: <504704.patch.0b8f3faca840@nixpkgs.nixlore.dev>
In-Reply-To: <504704@nixpkgs.nixlore.dev>
References: <504704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504704/commits/0b8f3faca8408c07184675af49f832f7de498706
X-GitHub-Login: mfournier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fwdcloudsec/granted/compare/v0.38.0...v0.39.0
Changelog: https://github.com/fwdcloudsec/granted/releases/tag/v0.39.0
---
 pkgs/by-name/gr/granted/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 4b0a99f54c79..079eb7f6f6c3 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "granted";
-  version = "0.38.0";
+  version = "0.39.0";
 
   src = fetchFromGitHub {
     owner = "fwdcloudsec";
     repo = "granted";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-xHpYtHG0fJ/VvJ/4lJ90ept3yGzJRnmtFQFbYxJtxwY=";
+    sha256 = "sha256-/5JP6laC+k+O8GWSl1eo0slqzYzYB86UF3irDX6Z0iQ=";
   };
 
-  vendorHash = "sha256-Y8g5495IYgQ2lvq5qbnQmoxwEYfzzx12KfMS6wF2QXE=";
+  vendorHash = "sha256-L96zj/AEUze/SfuFeK+I1+w2zXcxr5BSW3wGQFbTbJU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
