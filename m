From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apple-source-releases: move to the whole `darwin` package set
Date: Mon, 06 Apr 2026 01:34:06 +0000
Message-ID: <507136.patch.aebdb27f20a4@nixpkgs.nixlore.dev>
In-Reply-To: <507136@nixpkgs.nixlore.dev>
References: <507136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507136/commits/aebdb27f20a4729622441c2932e3064dfc77e96d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New packages really shouldn’t be put in this package set anymore. It
mostly contains source releases and Darwin support packages.
---
 ci/OWNERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 528c6d45622b..374afcd510af 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -485,7 +485,7 @@ pkgs/by-name/lx/lxc*                    @adamcstephens
 
 # Darwin
 /pkgs/by-name/ap/apple-sdk                     @NixOS/darwin-core
-/pkgs/os-specific/darwin/apple-source-releases @NixOS/darwin-core
+/pkgs/os-specific/darwin                       @NixOS/darwin-core
 /pkgs/stdenv/darwin                            @NixOS/darwin-core
 
 # BEAM
