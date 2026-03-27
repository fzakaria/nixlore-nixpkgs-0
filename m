From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] renpyMinimal: init
Date: Fri, 27 Mar 2026 09:45:37 +0000
Message-ID: <504002.patch.f57cb0b761c1@nixpkgs.nixlore.dev>
In-Reply-To: <504002@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002/commits/f57cb0b761c15a9b1463b0327dbb0b05cadb5e62
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renpyMinimal/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/re/renpyMinimal/package.nix

diff --git a/pkgs/by-name/re/renpyMinimal/package.nix b/pkgs/by-name/re/renpyMinimal/package.nix
new file mode 100644
index 000000000000..d68b270b52f2
--- /dev/null
+++ b/pkgs/by-name/re/renpyMinimal/package.nix
@@ -0,0 +1,5 @@
+{
+  renpy,
+}:
+
+renpy.override { minimal = true; }
