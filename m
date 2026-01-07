From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: allow automatic creation of a local database
Date: Wed, 07 Jan 2026 09:29:32 +0000
Message-ID: <474570.c3718008288@nixpkgs.nixlore.dev>
In-Reply-To: <474570@nixpkgs.nixlore.dev>
References: <474570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474570#issuecomment-3718008288
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Took the name from https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/finance/libeufin/common.nix
The most often used option is `database.createLocally`, and maybe we should go for that simply because it lets us extend rather than having to deprecate if we even want to add more options.

I see that https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/services/web-app/homebox.nix for example does that, even with only one option.
