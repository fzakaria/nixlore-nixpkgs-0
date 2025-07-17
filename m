From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixpgks-reviewFull: init
Date: Thu, 17 Jul 2025 04:17:37 +0000
Message-ID: <425989.patch.94ef9b0e4809@nixpkgs.nixlore.dev>
In-Reply-To: <425989@nixpkgs.nixlore.dev>
References: <425989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425989/commits/94ef9b0e4809dd178a5a932be1c33a600a4fd626
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review with overrides enabling all optional features.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nixpkgs-reviewFull/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixpkgs-reviewFull/package.nix

diff --git a/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix b/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
new file mode 100644
index 000000000000..cb0bcff21ddb
--- /dev/null
+++ b/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix
@@ -0,0 +1,8 @@
+{ stdenv, nixpkgs-review }:
+
+nixpkgs-review.override {
+  withSandboxSupport = stdenv.hostPlatform.isLinux;
+  withNom = true;
+  withDelta = true;
+  withGlow = true;
+}
