From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kanidm: add herbetom as maintainer
Date: Wed, 14 Oct 2026 23:21:18 +0000
Message-ID: <574190.patch.66fc1120a5cf@nixpkgs.nixlore.dev>
In-Reply-To: <574190@nixpkgs.nixlore.dev>
References: <574190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574190/commits/66fc1120a5cf77b385837a5a3beeba8700e34313
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b1b9d82150a736d8fc4bf3c283ac79306f49a51)
---
 pkgs/servers/kanidm/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 9c5ee6266aa0..957720b433bd 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -204,6 +204,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       adamcstephens
       Flakebi
+      herbetom
     ];
     knownVulnerabilities = lib.optionals unsupported [
       ''
