From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tcping-rs: add changelog to meta
Date: Sun, 25 Jan 2026 01:28:51 +0000
Message-ID: <483524.patch.5eca146ae35b@nixpkgs.nixlore.dev>
In-Reply-To: <483524@nixpkgs.nixlore.dev>
References: <483524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483524/commits/5eca146ae35bd20407adc7debfcbecf437d7c3ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add changelog URL to tcping-rs package metadata
---
 pkgs/by-name/tc/tcping-rs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tc/tcping-rs/package.nix b/pkgs/by-name/tc/tcping-rs/package.nix
index 786f9e55e450..89084aae1ef0 100644
--- a/pkgs/by-name/tc/tcping-rs/package.nix
+++ b/pkgs/by-name/tc/tcping-rs/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   nix-update-script,
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "tcping-rs";
   version = "1.2.24";
@@ -27,6 +28,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "TCP Ping (tcping) Utility for Port Reachability";
     homepage = "https://github.com/lvillis/tcping-rs";
+    changelog = "https://github.com/lvillis/tcping-rs/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     mainProgram = "tcping";
     maintainers = with lib.maintainers; [ heitorPB ];
