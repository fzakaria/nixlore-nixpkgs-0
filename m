From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ouch-rar: init at 0.6.1
Date: Sun, 08 Mar 2026 19:56:45 +0000
Message-ID: <498005.patch.48b7434c3c86@nixpkgs.nixlore.dev>
In-Reply-To: <498005@nixpkgs.nixlore.dev>
References: <498005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498005/commits/48b7434c3c866effde70dba6c4417a861e579e92
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch-rar/package.nix | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 pkgs/by-name/ou/ouch-rar/package.nix

diff --git a/pkgs/by-name/ou/ouch-rar/package.nix b/pkgs/by-name/ou/ouch-rar/package.nix
new file mode 100644
index 000000000000..2bf91a102512
--- /dev/null
+++ b/pkgs/by-name/ou/ouch-rar/package.nix
@@ -0,0 +1 @@
+{ ouch }: ouch.override { enableUnfree = true; }
