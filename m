From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/59] python3Packages.opentelemetry-exporter-http-transport: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:50 +0000
Message-ID: <584769.patch.4f113dc74c43@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/4f113dc74c439436ed0b27d0e8e4d4e3c1317081
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../opentelemetry-exporter-http-transport/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix b/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
index 0ca852844490..35d2f9cb22f0 100644
--- a/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
+++ b/pkgs/development/python-modules/opentelemetry-exporter-http-transport/default.nix
@@ -24,7 +24,6 @@ buildPythonPackage (finalAttrs: {
   # but its version is synchronized with `opentelemetry-instrumentation` in another repository.
   inherit (opentelemetry-instrumentation) version;
   pyproject = true;
-  __structuredAttrs = true;
 
   inherit (opentelemetry-api) src;
 
