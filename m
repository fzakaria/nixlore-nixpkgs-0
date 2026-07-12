From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] llama-swap-minimal: init
Date: Sun, 12 Jul 2026 12:13:31 +0000
Message-ID: <541027.patch.be9a23a3b2db@nixpkgs.nixlore.dev>
In-Reply-To: <541027@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027/commits/be9a23a3b2db45bc04d457505b1a1a8615f1fc1c
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-swap-minimal/package.nix | 5 +++++
 pkgs/by-name/ll/llama-swap/package.nix         | 2 ++
 2 files changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/ll/llama-swap-minimal/package.nix

diff --git a/pkgs/by-name/ll/llama-swap-minimal/package.nix b/pkgs/by-name/ll/llama-swap-minimal/package.nix
new file mode 100644
index 000000000000..df9303570750
--- /dev/null
+++ b/pkgs/by-name/ll/llama-swap-minimal/package.nix
@@ -0,0 +1,5 @@
+{ llama-swap }:
+
+llama-swap.override {
+  withUI = false;
+}
diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index e2c0c31d5d49..066ef2f14b5d 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -145,6 +145,8 @@ buildGoModule (finalAttrs: {
     ];
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/mostlygeek/llama-swap";
     changelog = "https://github.com/mostlygeek/llama-swap/releases/tag/${finalAttrs.src.tag}";
