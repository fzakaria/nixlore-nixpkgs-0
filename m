From: "ash" <x-hv2j5m@keysmash.solutions>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hushboard: disable nixpkgs-update
Date: Fri, 19 Sep 2025 16:52:50 +0000
Message-ID: <444395.patch.773178cb4871@nixpkgs.nixlore.dev>
In-Reply-To: <444395@nixpkgs.nixlore.dev>
References: <444395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444395/commits/773178cb48716921d3d883b4e6894e4893e95ff8
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/hushboard/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
index b354be1ac63c..ef2860682c17 100644
--- a/pkgs/applications/audio/hushboard/default.nix
+++ b/pkgs/applications/audio/hushboard/default.nix
@@ -16,6 +16,9 @@
 
 buildPythonApplication {
   pname = "hushboard";
+  # r-ryantm keeps failing to update this package;
+  # there is no stable version available.
+  # nixpkgs-update: no auto update
   version = "unstable-2021-03-17";
   format = "setuptools";
 
