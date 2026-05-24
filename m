From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/85] xzar: build mcporter
Date: Sun, 24 May 2026 16:40:36 +0000
Message-ID: <523674.patch.a86c7a0d36ea@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/a86c7a0d36eab6a76dcc74449e6986021bf94503
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 xzar.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/xzar.sh b/xzar.sh
index 8ca8b7f483af..8dac09e37350 100644
--- a/xzar.sh
+++ b/xzar.sh
@@ -22,3 +22,5 @@ for flavour in $flavours; do
 done
 build nix
 upload nix
+build mcporter
+upload mcporter
