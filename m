From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] beamPackages.expert: 0.1.0-rc.2 -> 0.1.0-rc.4
Date: Mon, 30 Mar 2026 16:34:58 +0000
Message-ID: <505045.patch.e086316547be@nixpkgs.nixlore.dev>
In-Reply-To: <505045@nixpkgs.nixlore.dev>
References: <505045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505045/commits/e086316547be4078f6edc3b311a22e9fecb33f5d
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elixir-lang/expert/blob/v0.1.0-rc.4/CHANGELOG.md
(cherry picked from commit f85502cd904b427ae87fca6fa2e8d764a26c8251)
---
 pkgs/development/beam-modules/expert/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index 057994457b85..8448f51e6045 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -6,13 +6,13 @@
   fetchMixDeps,
 }:
 let
-  version = "0.1.0-rc.2";
+  version = "0.1.0-rc.4";
 
   src = fetchFromGitHub {
     owner = "elixir-lang";
     repo = "expert";
     tag = "v${version}";
-    hash = "sha256-5BGI0bLGCvYyMT4GNHLalin1jg9UW6qtFC7B8OssHCc=";
+    hash = "sha256-DghNlNbGUTMX859Y9HYRowCXvAxZKJffodTzy94Mb5Q=";
   };
 
   engineDeps = fetchMixDeps {
