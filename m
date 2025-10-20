From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/45] fetchDenoDeps: add more todos
Date: Mon, 20 Oct 2025 16:53:30 +0000
Message-ID: <453904.patch.d3f8e27d627b@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/d3f8e27d627bdae49f20d2f6305ef25bda7505a0
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/fetch-deno-deps/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
index eefe2deedbbe..901e02613b30 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/default.nix
+++ b/pkgs/build-support/deno/fetch-deno-deps/default.nix
@@ -35,6 +35,10 @@ let
       };
     };
 
+# TODO: use lib.extendMkDerivation
+# TODO: use make sure to still hash the relevant args, but not the rest
+# TODO: fix usage guide (according to
+
   singleFodFetcher =
     {
       transformedDenoLock,
