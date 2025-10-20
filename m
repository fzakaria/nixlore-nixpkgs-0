From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/45] fetchDenoDeps: add section to readme on how to run tests
Date: Mon, 20 Oct 2025 16:53:34 +0000
Message-ID: <453904.patch.d19ba00c0ce1@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/d19ba00c0ce17c1d1d0fcf2c92381b4175c2332b
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/readme.md | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/readme.md b/pkgs/build-support/deno/fetch-deno-deps/readme.md
index e4a9e8a300b0..6e363ff5e0fd 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/readme.md
+++ b/pkgs/build-support/deno/fetch-deno-deps/readme.md
@@ -13,6 +13,18 @@ Related files:
 - `./import-from-lock-feature.md`: information about the import-from-lock feature
 - `./missing-deno-features.md`: information about the
 
+## Run tests
+
+```sh
+nix-build . -A tests.build-deno-package.fetchDenoDeps-e2e-tests.just-jsr-linux
+nix-build . -A tests.build-deno-package.fetchDenoDeps-e2e-tests.with-https-linux
+nix-build . -A tests.build-deno-package.fetchDenoDeps-e2e-tests.with-https-and-npm-linux
+nix-build . -A tests.build-deno-package.fetchDenoDeps-integration-tests
+```
+
+Read more about the tests in
+`/pkgs/test/build-deno-package/integration-tests/readme.md`
+
 ## Intro
 
 Deno's dependency cache API is very complex and obscure. It requires a lot of
