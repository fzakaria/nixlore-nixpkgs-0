From: "Skylar Hill" <stellarskylark@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nomadnet: Init at 1.0.1
Date: Sun, 10 May 2026 19:03:30 +0000
Message-ID: <518805.patch.3470ba677bc7@nixpkgs.nixlore.dev>
In-Reply-To: <518805@nixpkgs.nixlore.dev>
References: <518805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518805/commits/3470ba677bc7d255d55c89395d6b404218ad1727
X-GitHub-Login: stellarskylark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nomadnet/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/no/nomadnet/package.nix

diff --git a/pkgs/by-name/no/nomadnet/package.nix b/pkgs/by-name/no/nomadnet/package.nix
new file mode 100644
index 000000000000..cf84b382edc4
--- /dev/null
+++ b/pkgs/by-name/no/nomadnet/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication nomadnet
