From: "Maxim Skokov" <skokovmaksimevg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cilium-cli, maintainers: add maxskokov as maintainer
Date: Mon, 02 Nov 2026 16:47:37 +0000
Message-ID: <582306.patch.a75e5b6808eb@nixpkgs.nixlore.dev>
In-Reply-To: <582306@nixpkgs.nixlore.dev>
References: <582306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582306/commits/a75e5b6808eb1f91f0660e8db8a868777cc10bed
X-GitHub-Login: maxskokov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/by-name/ci/cilium-cli/package.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ba10a7f770c..c6defdeae753 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18636,6 +18636,12 @@
     githubId = 89240935;
     name = "Maxim Moskalets";
   };
+  maxskokov = {
+    email = "skokovmaksimevg@gmail.com";
+    github = "maxskokov";
+    githubId = 241497653;
+    name = "Maxim Skokov";
+  };
   maxstrid = {
     email = "mxwhenderson@gmail.com";
     github = "maxstrid";
diff --git a/pkgs/by-name/ci/cilium-cli/package.nix b/pkgs/by-name/ci/cilium-cli/package.nix
index dfec733ab559..177ef1038ace 100644
--- a/pkgs/by-name/ci/cilium-cli/package.nix
+++ b/pkgs/by-name/ci/cilium-cli/package.nix
@@ -58,6 +58,7 @@ buildGoModule (finalAttrs: {
       humancalico
       qjoly
       ryan4yin
+      maxskokov
     ];
     mainProgram = "cilium";
   };
