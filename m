From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad-driver-podman: 0.6.5 -> 0.6.6
Date: Mon, 26 Oct 2026 20:04:25 +0000
Message-ID: <579370.patch.f679aaeec4fb@nixpkgs.nixlore.dev>
In-Reply-To: <579370@nixpkgs.nixlore.dev>
References: <579370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579370/commits/f679aaeec4fbd5ce28c90af88e1c01ea0a17bd06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomad-driver-podman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nomad-driver-podman/package.nix b/pkgs/by-name/no/nomad-driver-podman/package.nix
index 72c7a1b01f79..3de537ac48a3 100644
--- a/pkgs/by-name/no/nomad-driver-podman/package.nix
+++ b/pkgs/by-name/no/nomad-driver-podman/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "nomad-driver-podman";
-  version = "0.6.5";
+  version = "0.6.6";
 
   src = fetchFromGitHub {
     owner = "hashicorp";
     repo = "nomad-driver-podman";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ZUZr992bK4e08bh6peYN5B35N7PEVTOSySUWwQ132iA=";
+    sha256 = "sha256-Zxi3VNEPrGYibQSRfCxy7T85yJUyC8yLlJNnPfHq3UE=";
   };
 
-  vendorHash = "sha256-AmG4YQNW20wRfNHl9l8RkByrTIfmAjBxnWvndf1jqYU=";
+  vendorHash = "sha256-QgKTk3HPsldu0SVIyVq18e7MMJlDUTTpzcd6NO0UNic=";
 
   subPackages = [ "." ];
 
