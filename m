From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/85] ci: fix
Date: Sun, 24 May 2026 16:40:48 +0000
Message-ID: <523674.patch.633a01c049e3@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/633a01c049e387ea5aa88f5f01d518295e154c02
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitlab-ci.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 09de86e010a2..42deb472a801 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -17,6 +17,7 @@ build_aarch64-darwin:
   - macos
   script:
     - 'nix profile install nixpkgs#gnutar'
+    - 'nix profile install nixpkgs#coreutils'
     - bash build.sh
     - bash xzar-install.sh
     - bash xzar.sh
