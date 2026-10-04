From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages_6.chickenEggs.tcprepl: init at 6.1.0
Date: Sun, 04 Oct 2026 15:40:36 +0000
Message-ID: <570198.patch.77e22dfdc852@nixpkgs.nixlore.dev>
In-Reply-To: <570198@nixpkgs.nixlore.dev>
References: <570198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570198/commits/77e22dfdc852099293ea648cd38434d041de7906
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/6/deps.toml | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/chicken/6/deps.toml b/pkgs/development/compilers/chicken/6/deps.toml
index aca7f2a67e8f..535a9b14049c 100644
--- a/pkgs/development/compilers/chicken/6/deps.toml
+++ b/pkgs/development/compilers/chicken/6/deps.toml
@@ -1798,6 +1798,13 @@ sha256 = "00qwa5vxd7yfn371qrsr9ihv2kkvs15017gdivlc3ynizwwdhgbc"
 synopsis = "Thread Utilities"
 version = "2.3.0"
 
+[tcprepl]
+dependencies = ["srfi-18"]
+license = "bsd"
+sha256 = "q9XEdyvXsdnXrmy2UpV2TsZ7gucXFUV87vaAY5Oubjs="
+synopsis = "Simple networked REPL over TCP"
+version = "6.1.0"
+
 [tick]
 dependencies = ["commands", "optimism", "simple-logger", "simple-sha1", "srfi-1", "srfi-13", "xdg-basedir"]
 license = "bsd"
