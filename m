From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dness: 0.5.7 -> 0.6.0
Date: Thu, 26 Mar 2026 04:19:02 +0000
Message-ID: <503591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503591
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #503088.

Includes the version bump from the auto-update bot plus drops the
native-tls build inputs (`openssl`, `pkg-config`) since 0.6.0 switched
to `rustls-tls-webpki-roots` upstream.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503591
base-commit: 7024759edcd9fa15d02e842c0f0a4c3476300855
