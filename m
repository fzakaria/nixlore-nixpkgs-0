From: "Finn Loske" <finn@finnloske.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add fnl
Date: Sun, 25 Oct 2026 23:30:24 +0000
Message-ID: <579017.patch.9d674350e27b@nixpkgs.nixlore.dev>
In-Reply-To: <579017@nixpkgs.nixlore.dev>
References: <579017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579017/commits/9d674350e27b04ee442d1ee73114acedb4e79d19
X-GitHub-Login: benular
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/bl/blogr-cli/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 121761a42cd8..ea628083c354 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9828,6 +9828,12 @@
     githubId = 5918766;
     name = "Franz Thoma";
   };
+  fnl = {
+    email = "nixos@finnloske.de";
+    github = "benular";
+    githubId = 136812920;
+    name = "Finn Loske";
+  };
   fnune = {
     email = "fausto.nunez@mailbox.org";
     github = "fnune";
diff --git a/pkgs/by-name/bl/blogr-cli/package.nix b/pkgs/by-name/bl/blogr-cli/package.nix
index df4a0ef89b6c..e823b31e1ba2 100644
--- a/pkgs/by-name/bl/blogr-cli/package.nix
+++ b/pkgs/by-name/bl/blogr-cli/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Write, edit, and publish your blog without ever leaving your terminal";
     homepage = "https://github.com/bahdotsh/blogr";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.fnl ];
     mainProgram = "blogr";
   };
 })
