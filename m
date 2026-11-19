From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] akkoma-fe: 3.19.0 -> 3.20.0
Date: Thu, 19 Nov 2026 10:10:47 +0000
Message-ID: <590317.patch.744ec86e38e6@nixpkgs.nixlore.dev>
In-Reply-To: <590317@nixpkgs.nixlore.dev>
References: <590317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590317/commits/744ec86e38e69820e1303dfd707dac667be60faf
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ak/akkoma-fe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma-fe/package.nix b/pkgs/by-name/ak/akkoma-fe/package.nix
index ae489ed7dcc4..cade1ac524d0 100644
--- a/pkgs/by-name/ak/akkoma-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-fe/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "akkoma-fe";
-  version = "3.19.0";
+  version = "3.20.0";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma-fe";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2uyyW/Ai0lbjj/nxjpN039iskg9UQ4QqUmjnhvsj33k=";
+    hash = "sha256-DQPFdpzFBlYa3yap8Dimqkq6a8FjwIJvOHe3TTwFFIU=";
 
     # upstream repository archive fetching is broken
     forceFetchGit = true;
