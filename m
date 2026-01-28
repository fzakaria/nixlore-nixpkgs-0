From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wpsoffice-cn: fix update script
Date: Wed, 28 Jan 2026 17:04:51 +0000
Message-ID: <484789.patch.88e38124f7fe@nixpkgs.nixlore.dev>
In-Reply-To: <484789@nixpkgs.nixlore.dev>
References: <484789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484789/commits/88e38124f7fee4e6b74681de4dd9c8630c21521e
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice-cn/update.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/wp/wpsoffice-cn/update.sh b/pkgs/by-name/wp/wpsoffice-cn/update.sh
index 50923b0f6aa9..25c309f3edf3 100755
--- a/pkgs/by-name/wp/wpsoffice-cn/update.sh
+++ b/pkgs/by-name/wp/wpsoffice-cn/update.sh
@@ -3,6 +3,8 @@
 
 set -euo pipefail
 
+cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
 export SSL_CERT_FILE=$NIX_SSL_CERT_FILE
 
 readonly SECURITY_KEY="7f8faaaa468174dc1c9cd62e5f218a5b"
