From: "valyntyler" <valyntyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slskd `user` option broken
Date: Wed, 08 Jul 2026 19:00:36 +0000
Message-ID: <539692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539692
X-GitHub-Login: valyntyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.slskd.user` can be set but the service starts with the flag `--app-dir /var/lib/slskd`. this means that for the service can not access for instance `/home/user/Downloads` since it does not believe it exists.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539692
