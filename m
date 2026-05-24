From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/85] xzar: drop nexa from build rooster
Date: Sun, 24 May 2026 16:41:05 +0000
Message-ID: <523674.patch.d64165ed1275@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/d64165ed1275ab98969b93cb57c4ff2e3442ae8c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/xzar.sh b/xzar.sh
index 8935dab3bae0..82a860811798 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -24,8 +24,6 @@ build nix
 upload nix
 build mcporter
 upload mcporter
-build nexa
-upload nexa
 build cudatoolkit
 upload cudatoolkit
 build rocmPackages.rocm-smi
