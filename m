From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/OWNERS: update nginx maintainers
Date: Mon, 29 Jun 2026 08:56:02 +0000
Message-ID: <536585.patch.15a598bb64f4@nixpkgs.nixlore.dev>
In-Reply-To: <536585@nixpkgs.nixlore.dev>
References: <536585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536585/commits/15a598bb64f41f4a418a647fdf037a2f2a25b144
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 2583a7bd71e4..113a379af0aa 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -327,6 +327,11 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /nixos/tests/kea.nix @mweinelt
 /nixos/tests/knot.nix @mweinelt
 
+# Web servers
+/doc/packages/nginx.section.md @leona-ya @Ma27
+/pkgs/servers/http/nginx/ @helsinki-Jo @leona-ya @Ma27
+/nixos/modules/services/web-servers/nginx/ @leona-ya @Ma27
+
 # D
 /pkgs/build-support/dlang @jtbx @TomaSajt
 
