From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] systemd: remove outdated comment
Date: Mon, 13 Oct 2025 20:39:04 +0000
Message-ID: <451781.patch.251a798347ab@nixpkgs.nixlore.dev>
In-Reply-To: <451781@nixpkgs.nixlore.dev>
References: <451781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451781/commits/251a798347aba0d63861525b0eb2adc157e8f8bb
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e1bfa4431f28..400febccc098 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -204,8 +204,6 @@ stdenv.mkDerivation (finalAttrs: {
   inherit pname;
   version = "258";
 
-  # We use systemd/systemd-stable for src, and ship NixOS-specific patches inside nixpkgs directly
-  # This has proven to be less error-prone than the previous systemd fork.
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "systemd";
