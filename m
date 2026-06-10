From: "bogorad" <bogorad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anytype : not deploy correctly on NixOS 25.11 (no menu entry, duplicate dock with whatsapp-electron)
Date: Wed, 10 Jun 2026 10:02:10 +0000
Message-ID: <518769.c4668909378@nixpkgs.nixlore.dev>
In-Reply-To: <518769@nixpkgs.nixlore.dev>
References: <518769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518769#issuecomment-4668909378
X-GitHub-Login: bogorad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran across a similar issue. Turned out to be a bug working with keystore. I patched it, allowing to use SOPS-nix backed files for secrets.

https://github.com/bogorad/anytype-nix-latest
