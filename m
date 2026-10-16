From: "Kasifrasi" <ardit.abrashi03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc/release-notes: mention Readest XWayland requirement
Date: Fri, 16 Oct 2026 15:23:35 +0000
Message-ID: <574874.patch.782f24a4d786@nixpkgs.nixlore.dev>
In-Reply-To: <574874@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874/commits/782f24a4d786f6bba56f506e093d9b287fc65238
X-GitHub-Login: Kasifrasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Document that Readest uses CEF instead of WebKitGTK on Linux and that
Wayland sessions require XWayland.

Assisted-by: OpenAI Codex (GPT-6)
---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 125dfd690f99..bdfd4cbe6dbb 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -57,6 +57,8 @@
 
 - `moon` has been updated to `2.x` and needs manual migration. See the [migration guide](https://moonrepo.dev/docs/migrate/2.0) for instructions.
 
+- `readest` now uses CEF instead of WebKitGTK on Linux. Wayland sessions require XWayland.
+
 - `paperless-manage` now uses `runuser` instead of automatically calling `sudo` to set user/group before running. Invoke the script with `sudo paperless-manage` or an equivalent elevation tool of your choice
 
 - OpenSSL now prefers the system CA bundle at `/etc/ssl/certs/ca-certificates.crt` on both Linux and Darwin, falling back to `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` only when the system bundle is absent.
