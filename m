From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firebird_4: 4.0.5 -> 4.0.6
Date: Mon, 18 Aug 2025 20:50:17 +0000
Message-ID: <434826.patch.8d2864e9d7fa@nixpkgs.nixlore.dev>
In-Reply-To: <434826@nixpkgs.nixlore.dev>
References: <434826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434826/commits/8d2864e9d7faf9b458c0294b41dea161a72b8076
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-24975.
https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-fx9r-rj68-7p69

https://github.com/FirebirdSQL/firebird/blob/v4.0.6/CHANGELOG.md
(cherry picked from commit 9dfd93392e3d72a9de5a0fa3d75090110ecd8df7)
---
 pkgs/servers/firebird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index 557231de14f3..8bf644719896 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -82,13 +82,13 @@ rec {
   firebird_4 = stdenv.mkDerivation (
     base
     // rec {
-      version = "4.0.5";
+      version = "4.0.6";
 
       src = fetchFromGitHub {
         owner = "FirebirdSQL";
         repo = "firebird";
         rev = "v${version}";
-        hash = "sha256-OxkPpmnYTl65ns+hKHJd5IAPUiMj0g3HUpyRpwDNut8=";
+        hash = "sha256-65wfG6huDzvG/tEVllA58OfZqoL4U/ilw5YIDqQywTs=";
       };
 
       nativeBuildInputs = base.nativeBuildInputs ++ [ unzip ];
