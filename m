From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/85] xzar: add cudatoolkit, rocm-smi
Date: Sun, 24 May 2026 16:41:03 +0000
Message-ID: <523674.patch.fddf56803c05@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/fddf56803c0534ddef1f32381be75f8a0acd1fd3
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/xzar.sh b/xzar.sh
index 6daf3a49bc1e..30fc4c9ddcce 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -26,3 +26,7 @@ build mcporter
 upload mcporter
 build nexa
 upload nexa
+build cudatoolkit
+upload cudatoolkit
+build rocmPackages.rocm-smi
+upload rocmPackages.rocm-smi
