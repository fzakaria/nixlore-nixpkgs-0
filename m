From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 10.13.1 -> 10.14.0
Date: Sat, 02 Aug 2025 07:48:48 +0000
Message-ID: <430304.patch.70abd6400600@nixpkgs.nixlore.dev>
In-Reply-To: <430304@nixpkgs.nixlore.dev>
References: <430304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430304/commits/70abd640060099d2252e78a55e4656dd6e209f73
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v10.14.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 machines                                | 1 +
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)
 create mode 100644 machines

diff --git a/machines b/machines
new file mode 100644
index 000000000000..5dbd63a32d31
--- /dev/null
+++ b/machines
@@ -0,0 +1 @@
+ssh-ng://bob-the-builder@andromeda.lan x86_64-linux /run/agenix/bob-the-builder.key 4 4 nixos-test,benchmark,big-parallel,kvm - -
diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 8f10f6065a66..189f18727da5 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
     };
     "10" = {
-      version = "10.13.1";
-      hash = "sha256-D57UjYCJlq4AeDX7XEZBz5owDe8u3cnpV9m75HaMXyg=";
+      version = "10.14.0";
+      hash = "sha256-KXU05l1YQkUFOcHoAiyIMateH+LrdGZHh6gVUZVC1iA=";
     };
   };
 
