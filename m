From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] python3Packages.home-assistant-chip-core: drop broken updateScript
Date: Tue, 10 Nov 2026 05:35:25 +0000
Message-ID: <585926.patch.5161eced3f8a@nixpkgs.nixlore.dev>
In-Reply-To: <585926@nixpkgs.nixlore.dev>
References: <585926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585926/commits/5161eced3f8ad39c61879429513b23fac22ea7a7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 .../python-modules/home-assistant-chip-core/default.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index 70d20bec4bde..41bbe5352c1e 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -55,6 +55,9 @@ buildPythonPackage rec {
 
   doCheck = false; # no tests
 
+  # The src and version come from home-assistant-chip-wheels
+  passthru.updateScript = null;
+
   meta = {
     description = "Python-base APIs and tools for CHIP";
     homepage = "https://github.com/home-assistant-libs/chip-wheels";
