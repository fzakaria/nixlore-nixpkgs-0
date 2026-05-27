From: "Dennis Schridde" <heri@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add devurandom
Date: Wed, 27 May 2026 20:12:06 +0000
Message-ID: <524991.patch.f97f6cd36720@nixpkgs.nixlore.dev>
In-Reply-To: <524991@nixpkgs.nixlore.dev>
References: <524991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524991/commits/f97f6cd36720682397742f5672a90bc8cc7b1069
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 514b833f5708..d92cb6ffc314 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7229,6 +7229,14 @@
     githubId = 1427254;
     name = "Jack O'Sullivan";
   };
+  devurandom = {
+    name = "Dennis Schridde";
+    email = "heri@mailbox.org";
+    matrix = "@devurandom:matrix.org";
+    github = "devurandom";
+    githubId = 63082;
+    keys = [ { fingerprint = "F857 7089 4E67 B9FF 705A  91A5 4DC8 A2F1 0752 C237"; } ];
+  };
   devusb = {
     email = "mhelton@devusb.us";
     github = "devusb";
