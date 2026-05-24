From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/85] xzar: upload nix
Date: Sun, 24 May 2026 16:40:30 +0000
Message-ID: <523674.patch.eb2683770229@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/eb26837702299804325971262182e7c3a0f78f1a
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xzar.sh b/xzar.sh
index 372db4858c77..f9fb64df0920 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -14,3 +14,5 @@ for flavour in cpu rocm cuda vulkan; do
   build "ollama-$flavour"
   upload "ollama/$flavour"
 done
+build nix
+upload nix
