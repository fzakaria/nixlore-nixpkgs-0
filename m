From: "silvanshade" <silvanshade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.4.20 -> 2026.5.3
Date: Sat, 09 May 2026 04:53:58 +0000
Message-ID: <518266.patch.8a899da6add3@nixpkgs.nixlore.dev>
In-Reply-To: <518266@nixpkgs.nixlore.dev>
References: <518266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518266/commits/8a899da6add3f8f62574a47f7ec0574eaa255c0f
X-GitHub-Login: silvanshade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 38549a1186a8..d7a42dd8dd12 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.4.20";
+  version = "2026.5.3";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6WGYjXx1AuUDbYIAHh0PdSUC+zDXq4mC5LY+r1vLiKc=";
+    hash = "sha256-36LNeoVApJyIwKRpR5fHRqKHMxOnDVVuJAi3fdpv7cw=";
   };
 
-  cargoHash = "sha256-8JAxt9m8StOSNbUKZBNwQWoXwX+gXLGdNZYlRSH0SLM=";
+  cargoHash = "sha256-c3VDoPAubf1fFUILgiwAmkt2cINjv2fdGSsWJSIowEo=";
 
   nativeBuildInputs = [
     installShellFiles
