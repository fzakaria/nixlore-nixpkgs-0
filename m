From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] cosmic-player: 1.0.0-beta.3 -> 1.0.0-beta.4
Date: Tue, 28 Oct 2025 21:31:51 +0000
Message-ID: <456591.patch.3face2b83627@nixpkgs.nixlore.dev>
In-Reply-To: <456591@nixpkgs.nixlore.dev>
References: <456591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456591/commits/3face2b83627df45918f64d441fcb1c089b5461f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pop-os/cosmic-player/compare/epoch-1.0.0-beta.3...epoch-1.0.0-beta.4
---
 pkgs/by-name/co/cosmic-player/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-player/package.nix b/pkgs/by-name/co/cosmic-player/package.nix
index 7992e56ecb98..0171b31bb22c 100644
--- a/pkgs/by-name/co/cosmic-player/package.nix
+++ b/pkgs/by-name/co/cosmic-player/package.nix
@@ -18,14 +18,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-player";
-  version = "1.0.0-beta.3";
+  version = "1.0.0-beta.4";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-player";
     tag = "epoch-${finalAttrs.version}";
-    hash = "sha256-e2BBXfPUl9L/cyPAEwkoS0Z3JrW5/K7cpreP5jcW/c4=";
+    hash = "sha256-+LMXtiUxal4xSmtG9vHDSZxwzyjOhmS6ZZ7HppB7p7w=";
   };
 
   cargoHash = "sha256-fnX5BkzRAetKxHZ9XyWdmG6TSxFqGJsmg16zlpYG9Ag=";
