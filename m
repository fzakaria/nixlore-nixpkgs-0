From: "David Pesticcio" <david.pesticcio+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squid: Include missing file in installPhase, log_file_daemon
Date: Mon, 04 Aug 2025 22:13:11 +0000
Message-ID: <431043.patch.ba4e30cb287e@nixpkgs.nixlore.dev>
In-Reply-To: <431043@nixpkgs.nixlore.dev>
References: <431043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431043/commits/ba4e30cb287ec51ef130a113219d137fc7f64566
X-GitHub-Login: DavidPesticcio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squid/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index 569c9f556f2e..56bb9d698eb8 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp src/squid $out/bin
     cp src/unlinkd $out/libexec
     cp src/mime.conf.default $out/etc/mime.conf
+    cp src/log/file/log_file_daemon $out/libexec
     cp -r icons $out/share
     cp -r errors $out/share
     runHook postInstall
