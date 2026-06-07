From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: improve eval warn of removed options for using Dovecot 2.3
Date: Sun, 07 Jun 2026 21:55:11 +0000
Message-ID: <529144.c4644217764@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144#issuecomment-4644217764
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please leave the '...' quotes as they were, or change them to ‘...’.

> should the `protocols.imap` also defaults to `true`?

I think I didn’t do that on purpose, to leave the default configuration as much as possible. Arguably we already don’t do that with auth_mechanisms for example but whatever. This is something I would leave up to user configuration.
