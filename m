From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] workflows/periodic-merges: add 26.11 release branches
Date: Tue, 24 Nov 2026 19:15:21 +0000
Message-ID: <592683.patch.714ad3763f33@nixpkgs.nixlore.dev>
In-Reply-To: <592683@nixpkgs.nixlore.dev>
References: <592683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592683/commits/714ad3763f332c1e87d6e0ded5ce862c7e261fc2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 5066b8570e9a05fddeb7d56614570b521cd2a75a)
---
 .github/workflows/periodic-merge-24h.yml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/periodic-merge-24h.yml b/.github/workflows/periodic-merge-24h.yml
index 5196891274a2..400980c69f12 100644
--- a/.github/workflows/periodic-merge-24h.yml
+++ b/.github/workflows/periodic-merge-24h.yml
@@ -37,10 +37,12 @@ jobs:
             into: staging-26.05
           - from: release-26.05
             into: staging-nixos-26.05
-          - from: master
+          - from: release-26.11
             into: staging-next-26.11
           - from: staging-next-26.11
             into: staging-26.11
+          - from: release-26.11
+            into: staging-nixos-26.11
           - name: merge-base(master,staging) → haskell-updates
             from: master staging
             into: haskell-updates
