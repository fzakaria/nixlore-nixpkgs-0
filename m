From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calibre-no-speech: init at 8.13.0
Date: Thu, 30 Oct 2025 20:51:08 +0000
Message-ID: <457089.patch.fa10074fa76e@nixpkgs.nixlore.dev>
In-Reply-To: <457089@nixpkgs.nixlore.dev>
References: <457089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457089/commits/fa10074fa76e71e5fd5ad1ccf1142ef51d2d15ff
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre-no-speech/package.nix | 3 +++
 1 file changed, 3 insertions(+)
 create mode 100644 pkgs/by-name/ca/calibre-no-speech/package.nix

diff --git a/pkgs/by-name/ca/calibre-no-speech/package.nix b/pkgs/by-name/ca/calibre-no-speech/package.nix
new file mode 100644
index 000000000000..c0714078949e
--- /dev/null
+++ b/pkgs/by-name/ca/calibre-no-speech/package.nix
@@ -0,0 +1,3 @@
+{ calibre }:
+
+calibre.override { speechSupport = false; }
