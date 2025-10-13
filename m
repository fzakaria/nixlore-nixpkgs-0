From: "qzylinra" <225773816+qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] keyguard: fix arm64
Date: Mon, 13 Oct 2025 04:04:10 +0000
Message-ID: <451551.patch.0c2accfe08d3@nixpkgs.nixlore.dev>
In-Reply-To: <451551@nixpkgs.nixlore.dev>
References: <451551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451551/commits/0c2accfe08d38630835e9632b59d5b9c9905b4f0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyguard/deps.json | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ke/keyguard/deps.json b/pkgs/by-name/ke/keyguard/deps.json
index 7640def133e9..f415b42ae892 100644
--- a/pkgs/by-name/ke/keyguard/deps.json
+++ b/pkgs/by-name/ke/keyguard/deps.json
@@ -2984,6 +2984,9 @@
   "org/jetbrains/compose/desktop#desktop-jvm-linux-x64/1.10.0-alpha01": {
    "pom": "sha256-z/keLG8RTFwJQ18qs4xUqSRxNNn5W66oJs/bw//iIeM="
   },
+  "org/jetbrains/compose/desktop#desktop-jvm-linux-arm64/1.10.0-alpha01": {
+   "pom": "sha256-LYKUvZ6EGJuIId5UNmy+JMQen0t2sXwl6I+daQJ6uUE="
+  },
   "org/jetbrains/compose/desktop#desktop-jvm-macos-arm64/1.8.2": {
    "pom": "sha256-S290UtIXCU0UQhfHocanMKEPZ2oLfu/nhdcmMuotNMQ="
   },
@@ -3709,6 +3712,10 @@
    "jar": "sha256-ZkuW2kLSLxpjppvDLkPG0eX+nGL5VES7Xx9TWlwRqAI=",
    "pom": "sha256-k4MjXDsckFvkgEtVEzOCITOQh1nZT+XVzGsBX45c6Po="
   },
+  "org/jetbrains/skiko#skiko-awt-runtime-linux-arm64/0.9.24": {
+   "jar": "sha256-hlWrRjir6GTuM0NqJWWN5b1mA4VlHHmB6vlxohDEVLg=",
+   "pom": "sha256-ab52bpJggnFqrd+F4hKWCcbM3DQEV38//yvdc6TCjoQ="
+  },
   "org/jetbrains/skiko#skiko-awt-runtime-macos-arm64/0.9.4.2": {
    "jar": "sha256-bi6GlwC5lL5fRjFIDmdTNXmXETE0iyrlUjbddNJyIWE=",
    "pom": "sha256-k6Jnui8eKqWK/PvEZXpogmQnbXPYBOI1pzhcO1lEVMk="
