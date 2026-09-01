From: "Your Name" <you@example.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] chore: ignore result symlink
Date: Tue, 01 Sep 2026 13:04:05 +0000
Message-ID: <558790.patch.53d1d054ea9c@nixpkgs.nixlore.dev>
In-Reply-To: <558790@nixpkgs.nixlore.dev>
References: <558790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558790/commits/53d1d054ea9c04f8f668cd534083954cd8f1fb59
X-GitHub-Login: 8E1P2E8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .gitignore | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 .gitignore

diff --git a/.gitignore b/.gitignore
new file mode 100644
index 000000000000..b2be92b7db01
--- /dev/null
+++ b/.gitignore
@@ -0,0 +1 @@
+result
