From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/test: correct 'dry' parameter
Date: Tue, 27 Jan 2026 00:05:05 +0000
Message-ID: <484224.patch.509f71892d2e@nixpkgs.nixlore.dev>
In-Reply-To: <484224@nixpkgs.nixlore.dev>
References: <484224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484224/commits/509f71892d2e94ee8ca1bc8f95959103eb92cb4c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
