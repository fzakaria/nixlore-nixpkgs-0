From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rl-25.11: Mention removed `services.postfixadmin` module
Date: Wed, 29 Oct 2025 15:48:14 +0000
Message-ID: <456758.patch.17e1f26d80dc@nixpkgs.nixlore.dev>
In-Reply-To: <456758@nixpkgs.nixlore.dev>
References: <456758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456758/commits/17e1f26d80dccee875c57c3db9a5a06092fa70b8
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2511.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index ec4bd00544df..2e73fe06aa0e 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -265,6 +265,8 @@
 
 - The `services.siproxd` module has been removed as `siproxd` is unmaintained and broken with libosip 5.x.
 
+- The `services.postfixadmin` module has been removed due to a lack of active maintainers.
+
 - `services.tor.torsocks.enable` no longer defaults to true if Tor and Tor client functionality is enabled.
 
 - `netbox-manage` script created by the `netbox` module no longer uses `sudo -u netbox` internally. It can be run as root and will change it's user to `netbox` using `runuser`
