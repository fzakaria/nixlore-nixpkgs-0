From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/github-script: add *.tsbuildinfo to gitignore
Date: Tue, 18 Aug 2026 22:34:26 +0000
Message-ID: <554095.patch.31a761940e5c@nixpkgs.nixlore.dev>
In-Reply-To: <554095@nixpkgs.nixlore.dev>
References: <554095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554095/commits/31a761940e5c4099aa164338c782303dd9cf78bd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b972175ebbd87501e1debd57366994890f24bc1)
---
 ci/github-script/.gitignore | 1 +
 1 file changed, 1 insertion(+)

diff --git a/ci/github-script/.gitignore b/ci/github-script/.gitignore
index 33a8fb974c64..2478b4b692e2 100644
--- a/ci/github-script/.gitignore
+++ b/ci/github-script/.gitignore
@@ -2,3 +2,4 @@ comparison
 comparison.zip
 node_modules
 step-summary.md
+*.tsbuildinfo
