From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/45] fetchDenoDeps: delete old todo
Date: Mon, 20 Oct 2025 16:53:29 +0000
Message-ID: <453904.patch.be84c01bf3f5@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/be84c01bf3f5fff9eab243734b68858a76f118f2
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/deno/src/fetcher/single-fod-fetcher.ts            | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
index b1bb4cc391fb..d64a3cd3f6e0 100644
--- a/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
+++ b/pkgs/build-support/deno/fetch-deno-deps/scripts/deno/src/fetcher/single-fod-fetcher.ts
@@ -1,7 +1,3 @@
-// TODO: use the hashes from the lockfile to verify integrity of downloads,
-// the problem is that the hashes use different encoding schemes, while `fetch`
-// expects a specific one, so some translation needs to happen, without any from the network.
-
 import { fetchAllJsr } from "./fetch-jsr.ts";
 import { fetchAllNpm } from "./fetch-npm.ts";
 import { addPrefix, getFileName, parseArgs } from "../utils.ts";
