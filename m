From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/karakeep: remove meilisearch workaround for dumpless upgrade
Date: Sun, 09 Aug 2026 15:48:51 +0000
Message-ID: <549487.c5232378532@nixpkgs.nixlore.dev>
In-Reply-To: <549487@nixpkgs.nixlore.dev>
References: <549487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549487#issuecomment-5232378532
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm happy to merge this to remove the crash, but this option is still not the default and has been renamed. The right fix should be to rename the option. I'll let you decide if this is the direction you want to go to. Happy to help merge something if it is.

Actually, the new `upgrade_db` setting is enabled by default in the `meilisearch` module: https://github.com/NixOS/nixpkgs/blob/5e897b193e0ca030184de17b9cb628b20a377a10/nixos/modules/services/search/meilisearch.nix#L187

So there's no need to also enable it in the karakeep module.
