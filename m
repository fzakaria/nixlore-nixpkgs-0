From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] radicle-tui: mark as broken
Date: Sat, 02 May 2026 12:15:18 +0000
Message-ID: <515858.patch.a7e309db3ce2@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/a7e309db3ce297e230dc006ea6353c915766348a
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-tui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/radicle-tui/package.nix b/pkgs/by-name/ra/radicle-tui/package.nix
index 0bca0b62642d..aed3f432bc7a 100644
--- a/pkgs/by-name/ra/radicle-tui/package.nix
+++ b/pkgs/by-name/ra/radicle-tui/package.nix
@@ -76,5 +76,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ];
     teams = [ lib.teams.radicle ];
     mainProgram = "rad-tui";
+    problems.broken.message = "src is not fetchable due to missing canonical references for release tags, the package depends on an outdated version of libgit2, and upstream is effectively not being maintained at the moment.";
   };
 })
