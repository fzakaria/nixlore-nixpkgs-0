From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anki-sync-server: Use hashed passwords for user accounts
Date: Wed, 03 Jun 2026 05:25:43 +0000
Message-ID: <519214.rc3346114901@nixpkgs.nixlore.dev>
In-Reply-To: <519214.patch.8203a6274885@nixpkgs.nixlore.dev>
References: <519214@nixpkgs.nixlore.dev> <519214.patch.8203a6274885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519214#discussion_r3346114901
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix

This description, and the description for `passwordFile`, should both mention the expected format and how to generate appropriate passwords I think?

The `WARNING` on the next line becomes misleading with this PR, so at least that bit needs rewording I think. Linking [upstream's docs](https://docs.ankiweb.net/sync-server.html#hashed-passwords) might make sense
