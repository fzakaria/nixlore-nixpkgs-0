From: "Christian Friedow" <christian@friedow.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codeowners: exclude the documentation team from release notes and redirects changes
Date: Thu, 22 Oct 2026 14:03:07 +0000
Message-ID: <577395.patch.e22788a90c3d@nixpkgs.nixlore.dev>
In-Reply-To: <577395@nixpkgs.nixlore.dev>
References: <577395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577395/commits/e22788a90c3d06431f6cc9a8af49969049b7f85c
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The documentation team receives too many review requests because it
owns all of /doc, which includes the release notes and redirects.json
that are touched by many unrelated PRs.

Assisted-by: OpenCode (GPT-5.6 Luna)
---
 ci/OWNERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index 1f58be139fe1..7334b2162efb 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -96,6 +96,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 
 # Nixpkgs documentation
 /doc                             @NixOS/documentation-team
+/doc/release-notes
 /maintainers/scripts/db-to-md.sh @jtojnar @ryantm
 /maintainers/scripts/doc @jtojnar @ryantm
 
@@ -120,7 +121,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 
 # NixOS Render Docs
 /pkgs/by-name/ni/nixos-render-docs @GetPsyched @hsjobeki
-/doc/redirects.json                @GetPsyched @NixOS/documentation-team
+/doc/redirects.json                @GetPsyched
 /nixos/doc/manual/redirects.json   @GetPsyched
 
 # NixOS QEMU virtualisation
