From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nginx.sso: Write configuration file to `/run/`
Date: Thu, 13 Nov 2025 10:25:08 +0000
Message-ID: <461198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461198
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not directly related to your change, but this should probably be changed to `/run/nginx-sso/config.yaml`. Otherwise, the secret values will be stored on disk in that file

_Originally posted by @oddlama in https://github.com/NixOS/nixpkgs/pull/460305#discussion_r2522348528_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461198
