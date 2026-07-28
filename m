From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.ariadne: fix build
Date: Tue, 28 Jul 2026 08:13:30 +0000
Message-ID: <546585.patch.20b7093f1905@nixpkgs.nixlore.dev>
In-Reply-To: <546585@nixpkgs.nixlore.dev>
References: <546585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546585/commits/20b7093f1905eda9ce4d377ff53d53d0da158b2b
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ariadne/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ariadne/default.nix b/pkgs/development/python-modules/ariadne/default.nix
index 6fff47cb42dd..38167e74726f 100644
--- a/pkgs/development/python-modules/ariadne/default.nix
+++ b/pkgs/development/python-modules/ariadne/default.nix
@@ -7,6 +7,7 @@
   hatchling,
   httpx,
   opentelemetry-api,
+  pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
@@ -41,6 +42,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     httpx
     opentelemetry-api
+    pyprojectVersionPatchHook
     pytest-asyncio
     pytest-mock
     pytestCheckHook
