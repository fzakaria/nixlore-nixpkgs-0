From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add missing systemd commit
Date: Fri, 08 Aug 2025 00:01:36 +0000
Message-ID: <431888.patch.8b9482ff531e@nixpkgs.nixlore.dev>
In-Reply-To: <431888@nixpkgs.nixlore.dev>
References: <431888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431888/commits/8b9482ff531e6675fd906dc600e3f19fe63cb84d
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index d7c6649e1125..64f3109dba20 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -285,3 +285,6 @@ b4532efe93882ae2e3fc579929a42a5a56544146
 # nixfmt 1.0.0
 62fe01651911043bd3db0add920af3d2935d9869 # !autorebase nix-shell --run treefmt
 5a0711127cd8b916c3d3128f473388c8c79df0da # !autorebase nix-shell --run treefmt
+
+# systemd: nixfmt
+b1c5cd3e794cdf89daa5e4f0086274a416a1cded
