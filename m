From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nextcloud: Should the module allow specifying the password salt and instance secret?
Date: Tue, 03 Feb 2026 14:48:56 +0000
Message-ID: <486577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486577
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Nextcloud community member just contributed https://github.com/nextcloud/server/pull/57978 which allows configuring the password salt and instance secret during installation.

Should the NixOS module provide options to make use of these new flags? It would also be possible to read them from `services.nextcloud.settings` where they would be specified for use after installation, without adding any new options.

CC @bachp @britter @dotlambda @Ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486577
