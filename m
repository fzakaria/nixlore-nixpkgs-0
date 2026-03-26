From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 26 Mar 2026 10:56:25 +0000
Message-ID: <500271.c4133616146@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4133616146
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest updates and  `sieve.pipeBins` set I now run into

> error: A definition for option `nodes.server.services.dovecot2.settings.plugin.sieve_plugins' is not of type `null or (list of string)'. Definition values:
> - In `/nix/store/zxbbnz2hjdz9vf66a5k8d08ynjqvrl16-source/nixos/modules/services/mail/dovecot.nix': "sieve_extprograms"

And with `imapsieve.mailbox` similarly

> error: A definition for option `nodes.server.services.dovecot2.settings.plugin.sieve_plugins' is not of type `null or (list of string)'. Definition values:
> - In `/nix/store/zxbbnz2hjdz9vf66a5k8d08ynjqvrl16-source/nixos/modules/services/mail/dovecot.nix': "sieve_imapsieve"
