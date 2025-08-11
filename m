From: "mushrowan" <mushrowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add command option
Date: Mon, 11 Aug 2025 18:56:49 +0000
Message-ID: <432329.c3176390251@nixpkgs.nixlore.dev>
In-Reply-To: <432329@nixpkgs.nixlore.dev>
References: <432329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432329#issuecomment-3176390251
X-GitHub-Login: mushrowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok should be all ready now! it took me longer than i'd like to admit that everything passed into server.succeed was just bash...

the test runs locally now so i'm not really sure what's up with the ofborg skipping, but if anyone has any ideas i'm all ears.

I could potentially add a test to make sure that you can't pass both backups.a.paths and backups.a.command, but maybe this is overdoing it? If it's not I'm more than happy to do that.
