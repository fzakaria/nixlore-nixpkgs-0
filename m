From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 18 Mar 2026 18:21:45 +0000
Message-ID: <500271.c4084693819@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4084693819
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  I have strong opinions about enablePAM too, if you want to hear them.

> Sure, what about it?

It's a historical artifact. It implies mail users need to be system users, which is a concept of the past. This also complicates the authentication stack quite a bit by pulling in all the PAM baggage.

I started selfhosting mail over 15y ago and all my setups since have relied on virtual users backed by SQL, LDAP or just the passwd-file driver.

The configuration is slightly more complicated than for the protocol toggles, so I'm not requesting to just yank it, but instead asking for your opinions about yanking it.
