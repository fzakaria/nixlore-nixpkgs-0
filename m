From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .git-blame-ignore-revs: add nixf-diagnose commits
Date: Sun, 05 Oct 2025 09:04:32 +0000
Message-ID: <448776.patch.fc48a7b73ca3@nixpkgs.nixlore.dev>
In-Reply-To: <448776@nixpkgs.nixlore.dev>
References: <448776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448776/commits/fc48a7b73ca388a03d3b78a8537a003bbc24a6ed
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .git-blame-ignore-revs | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.git-blame-ignore-revs b/.git-blame-ignore-revs
index 441b55cf6ebe..1948d8fdc7ce 100644
--- a/.git-blame-ignore-revs
+++ b/.git-blame-ignore-revs
@@ -292,3 +292,8 @@ b1c5cd3e794cdf89daa5e4f0086274a416a1cded
 #nixos/nextcloud: remove with lib usage
 b6088b0d8e13e8d18464d78935f0130052784658
 f7611cad5154a9096faa26d156a4079577bfae17
+
+# nixf-diagnose
+90e7159c559021ac4f4cc1222000f08a91feff69 # !autorebase nix-shell --run treefmt
+c283f32d296564fd649ef3ed268c1f1f7b199c49 # !autorebase nix-shell --run treefmt
+91a8fee3aaf79348aa2dc1552a29fc1b786c5133 # !autorebase nix-shell --run treefmt
