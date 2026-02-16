From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/github-script: add instructions for dependency updates
Date: Mon, 16 Feb 2026 00:07:15 +0000
Message-ID: <490870.patch.299bbe32b99b@nixpkgs.nixlore.dev>
In-Reply-To: <490870@nixpkgs.nixlore.dev>
References: <490870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490870/commits/299bbe32b99befc5edd978b430cc4a28c67f16a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a4282bc135a2b73cbbfbe0726bb8d379cdbaf86)
---
 ci/github-script/package.json | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/ci/github-script/package.json b/ci/github-script/package.json
index 9e9327e11ca7..6b25b6fa5603 100644
--- a/ci/github-script/package.json
+++ b/ci/github-script/package.json
@@ -1,5 +1,11 @@
 {
   "private": true,
+  "//": [
+    "Keep `@actions/core` and `@actions/github` in sync with",
+    "https://github.com/actions/github-script/blob/main/package.json.",
+    "Keep `@actions/artifact` and `bottleneck` in sync with",
+    "`.github/workflows/bot.yml`."
+  ],
   "dependencies": {
     "@actions/artifact": "5.0.3",
     "@actions/core": "1.11.1",
