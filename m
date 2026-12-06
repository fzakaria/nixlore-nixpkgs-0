From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] prometheus-ebpf-exporter: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:51 +0000
Message-ID: <598159.patch.e75eface1fbe@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/e75eface1fbe786d64b6538a7cec13cb96c47bab
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d24ebde762d6a79db08790a6de20321f588d570)
---
 pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
index 3ae9843f851a..cce6db0954bc 100644
--- a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
@@ -9,7 +9,7 @@
   libbpf,
   libelf,
   libsystemtap,
-  libz,
+  zlib,
 }:
 
 # BPF programs must be compiled with Clang
@@ -35,7 +35,7 @@ buildGoModule.override { stdenv = clangStdenv; } (finalAttrs: {
     libbpf
     libelf
     libsystemtap
-    libz
+    zlib
   ];
 
   env.CGO_LDFLAGS = "-l bpf";
