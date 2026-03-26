From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 26 Mar 2026 10:25:34 +0000
Message-ID: <500271.c4133406325@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4133406325
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sieve.scripts wasn't blocked from being able to be used on 2.4 yet and afaict it should.

@dblsaiko hmm... I'm using this to ensure that global sieve scripts are compiled with `sievec` - https://doc.dovecot.org/2.4.2/core/man/sievec.1.html. If this is dropped I think users would need to build their own workarounds to ensure that compilation happens, no? Maybe there is a new option somewhere that I'm missing, haven't worked my way through the new settings tbh. Looking at the docs compilation might not even be needed as `dovecot-lda` should take care of this ...
