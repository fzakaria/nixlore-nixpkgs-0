From: "Gus" <58223632+thegu5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-minimal: init at 32.0.1 This adds a new variant of obs-studio without browser or scripting support, reducing the size of the package from 3.6gb to ~1.2gb.
Date: Wed, 07 Jan 2026 17:26:13 +0000
Message-ID: <477807.patch.7e4d8f48cf1b@nixpkgs.nixlore.dev>
In-Reply-To: <477807@nixpkgs.nixlore.dev>
References: <477807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477807/commits/7e4d8f48cf1ba9255e19c8c7645f739dbef53e04
X-GitHub-Login: thegu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obs-studio-minimal/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/ob/obs-studio-minimal/package.nix

diff --git a/pkgs/by-name/ob/obs-studio-minimal/package.nix b/pkgs/by-name/ob/obs-studio-minimal/package.nix
new file mode 100644
index 000000000000..835af794ad92
--- /dev/null
+++ b/pkgs/by-name/ob/obs-studio-minimal/package.nix
@@ -0,0 +1,5 @@
+{ obs-studio }:
+obs-studio.override {
+  browserSupport = false;
+  scriptingSupport = false;
+}
