From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gavin-bc: add `__structuredAtttrs` and `strictDeps` attributes
Date: Tue, 11 Aug 2026 15:03:52 +0000
Message-ID: <551522.patch.8d4ecf6dfa2c@nixpkgs.nixlore.dev>
In-Reply-To: <551522@nixpkgs.nixlore.dev>
References: <551522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551522/commits/8d4ecf6dfa2c93f3b743526a0967e8e6835b595e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gavin-bc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ga/gavin-bc/package.nix b/pkgs/by-name/ga/gavin-bc/package.nix
index a9ef151d2908..60ff410d8873 100644
--- a/pkgs/by-name/ga/gavin-bc/package.nix
+++ b/pkgs/by-name/ga/gavin-bc/package.nix
@@ -9,6 +9,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gavin-bc";
   version = "7.1.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "gavinhoward";
     repo = "bc";
