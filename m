From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: add riscv64-linux platform
Date: Thu, 12 Feb 2026 09:17:03 +0000
Message-ID: <489731.patch.f2153b914c63@nixpkgs.nixlore.dev>
In-Reply-To: <489731@nixpkgs.nixlore.dev>
References: <489731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489731/commits/f2153b914c63665a8dad03428bc1f45e9e15840a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index baa40edd0f55..8a2429f304e3 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -170,6 +170,7 @@ buildGoModule (finalAttrs: {
       "x86_64-darwin"
       "aarch64-linux"
       "aarch64-darwin"
+      "riscv64-linux"
     ];
     mainProgram = "grafana-server";
   };
