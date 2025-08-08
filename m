From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add missing treewide commit
Date: Fri, 08 Aug 2025 11:25:26 +0000
Message-ID: <431985.patch.21d8e2a3d7e1@nixpkgs.nixlore.dev>
In-Reply-To: <431985@nixpkgs.nixlore.dev>
References: <431985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431985/commits/21d8e2a3d7e147837414184674a0043220034690
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 64f3109dba20..b7e95732b047 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -288,3 +288,6 @@ b4532efe93882ae2e3fc579929a42a5a56544146
 
 # systemd: nixfmt
 b1c5cd3e794cdf89daa5e4f0086274a416a1cded
+
+# treewide: Format all Nix files
+374e6bcc403e02a35e07b650463c01a52b13a7c8 # !autorebase nix-shell --run treefmt
