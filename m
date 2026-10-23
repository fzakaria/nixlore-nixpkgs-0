From: "Aveline Noir" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] perf-tools: add jm5905938 as maintainer
Date: Fri, 23 Oct 2026 10:48:47 +0000
Message-ID: <577754.patch.95ff0978ee72@nixpkgs.nixlore.dev>
In-Reply-To: <577754@nixpkgs.nixlore.dev>
References: <577754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577754/commits/95ff0978ee7255176cabc8b90cd4d5ead9b98e7c
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perf-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pe/perf-tools/package.nix b/pkgs/by-name/pe/perf-tools/package.nix
index 0730170ac50e..1ae913a49824 100644
--- a/pkgs/by-name/pe/perf-tools/package.nix
+++ b/pkgs/by-name/pe/perf-tools/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     homepage = "https://github.com/brendangregg/perf-tools";
     description = "Performance analysis tools based on Linux perf_events (aka perf) and ftrace";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jm5905938 ];
     license = lib.licenses.gpl2Plus;
   };
 }
