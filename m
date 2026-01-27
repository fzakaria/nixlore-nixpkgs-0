From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/test: correct 'dry' parameter
Date: Tue, 27 Jan 2026 00:19:09 +0000
Message-ID: <484229.patch.0755ffe6f1a7@nixpkgs.nixlore.dev>
In-Reply-To: <484229@nixpkgs.nixlore.dev>
References: <484229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484229/commits/0755ffe6f1a7f9ca2f6089812609e2a52ef2bebd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 509f71892d2e94ee8ca1bc8f95959103eb92cb4c)
---
 .github/workflows/test.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
index 20e7faf41630..26c8c8736f93 100644
--- a/.github/workflows/test.yml
+++ b/.github/workflows/test.yml
@@ -40,7 +40,7 @@ jobs:
               context,
               core,
               // Review comments will be posted by the main PR workflow on the pull_request_target event.
-              dry: false,
+              dry: true,
             })
 
       - name: Determine changed files
