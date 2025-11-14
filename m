From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .github/periodic-merge-24h: add staging-next-25.11 and staging-25.11
Date: Fri, 14 Nov 2025 10:03:13 +0000
Message-ID: <461526.patch.95dbbedeeedc@nixpkgs.nixlore.dev>
In-Reply-To: <461526@nixpkgs.nixlore.dev>
References: <461526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461526/commits/95dbbedeeedcff634a371882f516c8705853d122
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now merge master->staging-next-25.11 until branchoff happened.
---
 .github/workflows/periodic-merge-24h.yml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 481a54191349..5501dc0c0caf 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -35,6 +35,10 @@ jobs:
             into: staging-next-25.05
           - from: staging-next-25.05
             into: staging-25.05
+          - from: master
+            into: staging-next-25.11
+          - from: staging-next-25.11
+            into: staging-25.11
           - name: merge-base(master,staging) → haskell-updates
             from: master staging
             into: haskell-updates
