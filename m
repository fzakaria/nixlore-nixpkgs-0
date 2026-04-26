From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] firebird_4: 4.0.6 -> 4.0.7
Date: Sun, 26 Apr 2026 09:03:25 +0000
Message-ID: <513638.patch.98ce0a71d5e0@nixpkgs.nixlore.dev>
In-Reply-To: <513638@nixpkgs.nixlore.dev>
References: <513638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513638/commits/98ce0a71d5e0114b819e680157af4f8e04fdc056
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/FirebirdSQL/firebird/releases/tag/v4.0.7

diff: https://github.com/FirebirdSQL/firebird/compare/v4.0.6...v4.0.7
(cherry picked from commit acc082165dd22d81042c9ee66be96bdab803f7a2)
---
 pkgs/servers/firebird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index 884726b6c3fb..3ec890cc9505 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -96,13 +96,13 @@ rec {
   firebird_4 = stdenv.mkDerivation (
     base
     // rec {
-      version = "4.0.6";
+      version = "4.0.7";
 
       src = fetchFromGitHub {
         owner = "FirebirdSQL";
         repo = "firebird";
         rev = "v${version}";
-        hash = "sha256-65wfG6huDzvG/tEVllA58OfZqoL4U/ilw5YIDqQywTs=";
+        hash = "sha256-EnD0cTQSOh1fARjKdoOCR5UjpvVA96EZVVWfqlH+m48=";
       };
 
       nativeBuildInputs = base.nativeBuildInputs ++ [ unzip ];
