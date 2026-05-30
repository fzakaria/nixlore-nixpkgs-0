From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: add staging-nixos to `workflow backport`
Date: Sat, 30 May 2026 01:28:00 +0000
Message-ID: <525801.patch.d3b76b0e578f@nixpkgs.nixlore.dev>
In-Reply-To: <525801@nixpkgs.nixlore.dev>
References: <525801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525801/commits/d3b76b0e578fe90e244ba96066df377afb1fdec4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from https://github.com/NixOS/nixpkgs/commit/10056dd40d9aed2d3c7ecbe1a728cae9fb36ac6a

(cherry picked from commit 420f10510b85c88fda8ca0f8bfd4572674864d95)
---
 .github/labeler.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 25900e6d5d7a..045e2ef14435 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -9,6 +9,7 @@
           - '^release-'
           - '^staging-\d'
           - '^staging-next-\d'
+          - '^staging-nixos-\d'
 
 # NOTE: bsd, darwin and cross-compilation labels are handled by ofborg
 "6.topic: agda":
