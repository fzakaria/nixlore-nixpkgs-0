From: =?utf-8?b?4punLTQ0MDcyOSBbc29waGllXQ==?= <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.searx: fix fancy test
Date: Mon, 20 Oct 2025 07:45:01 +0000
Message-ID: <453771.patch.bc8a13da0b88@nixpkgs.nixlore.dev>
In-Reply-To: <453771@nixpkgs.nixlore.dev>
References: <453771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453771/commits/bc8a13da0b88956bb34d2ceb3147127be90e9aca
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/searx.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/searx.nix b/nixos/tests/searx.nix
index 18199e6db3ed..71a9750ac275 100644
--- a/nixos/tests/searx.nix
+++ b/nixos/tests/searx.nix
@@ -97,7 +97,7 @@
             "${pkgs.curl}/bin/curl --fail http://localhost/searx >&2"
         )
         fancy.succeed(
-            "${pkgs.curl}/bin/curl --fail http://localhost/searx/static/themes/simple/js/leaflet.js >&2"
+            "${pkgs.curl}/bin/curl --fail http://localhost/searx/static/themes/simple/js/searxng.core.min.js >&2"
         )
   '';
 }
