From: "Nicolas Mattia" <nicolas@nmattia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Test PR
Date: Tue, 07 Oct 2025 12:56:05 +0000
Message-ID: <449497.patch.05429e220920@nixpkgs.nixlore.dev>
In-Reply-To: <449497@nixpkgs.nixlore.dev>
References: <449497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449497/commits/05429e2209208d07d4942ae321e067552070eded
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/github-script/prepare.js | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 7ef825a3ca17..2d4f82bd6d76 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -1,6 +1,11 @@
 const { classify } = require('../supportedBranches.js')
 const { postReview } = require('./reviews.js')
 
+console.log("Hello, world!");
+
+process.exit(1);
+
+
 module.exports = async ({ github, context, core, dry }) => {
   const pull_number = context.payload.pull_request.number
 
