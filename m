From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/85] xzar: build lmstudio
Date: Sun, 24 May 2026 16:41:04 +0000
Message-ID: <523674.patch.24c795bc94d5@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/24c795bc94d5fe3f23b436008d35c20b4509c2a7
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xzar.sh b/xzar.sh
index 30fc4c9ddcce..8935dab3bae0 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -30,3 +30,5 @@ build cudatoolkit
 upload cudatoolkit
 build rocmPackages.rocm-smi
 upload rocmPackages.rocm-smi
+build lmstudio
+upload lmstudio
