From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: add missing opentelemetry-instrumentation-system-metrics
Date: Wed, 02 Dec 2026 04:21:17 +0000
Message-ID: <596419.patch.e0b39ee9df55@nixpkgs.nixlore.dev>
In-Reply-To: <596419@nixpkgs.nixlore.dev>
References: <596419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596419/commits/e0b39ee9df5581a203aa7656509f267ee4632ec1
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-webui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 1e9d19a9b6a1..7ce5bee16115 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -156,6 +156,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       opentelemetry-instrumentation-redis
       opentelemetry-instrumentation-requests
       opentelemetry-instrumentation-sqlalchemy
+      opentelemetry-instrumentation-system-metrics
       opentelemetry-sdk
       orjson
       pandas
