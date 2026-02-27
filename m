From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] linux_6_18: 6.18.13 -> 6.18.15
Date: Fri, 27 Feb 2026 22:59:20 +0000
Message-ID: <495018.patch.828b53a26cef@nixpkgs.nixlore.dev>
In-Reply-To: <495018@nixpkgs.nixlore.dev>
References: <495018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495018/commits/828b53a26cef3e183299364d6fce095e34ebdd43
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 70af74bcbef0..4a577d78ffed 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -30,9 +30,9 @@
         "lts": true
     },
     "6.18": {
-        "version": "6.18.13",
-        "hash": "sha256:0zv8qml075jpk2i58cxp61hm3yb74mpkbkjg15n87riqzmakqb7d",
-        "lts": false
+        "version": "6.18.15",
+        "hash": "sha256:0w7iy9mx1b42q4qz6y9rvny7nmvpwq0mf6b9vv84w4y4qcb64wbw",
+        "lts": true
     },
     "6.19": {
         "version": "6.19.5",
