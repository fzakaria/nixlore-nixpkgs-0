From: "Elias Vasylenko" <elias@vasylenko.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/keycloak: update release notes with keycloak cred changes
Date: Mon, 19 Jan 2026 20:50:03 +0000
Message-ID: <481753.patch.8a5bbd2f495b@nixpkgs.nixlore.dev>
In-Reply-To: <481753@nixpkgs.nixlore.dev>
References: <481753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481753/commits/8a5bbd2f495b95be1802d625fdfd65d13e9e9510
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index b20d1902c5c9..a8a163313375 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -306,3 +306,5 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
     ```
 
     **Do not set this globally!** This makes your setup inherently less secure.
+
+- `services.keycloak` now supports secrets to be configured as systemd credential names, rather than being configured as a path. This is more flexible: it allows use of encrypted credentials, as well as resolving secrets from systemd credential stores.
