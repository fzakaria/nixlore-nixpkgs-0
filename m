From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 16:30:58 +0000
Message-ID: <500271.c4128022168@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4128022168
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> dovecot[976]: auth: Error: passwd-file(carol@example.com): open(/run/dovecot2/userdb) failed: Permission denied (euid=46(dovecot2) egid=46(dovecot2) missing +r perm: /run/dovecot2/userdb, dir owned by 0:0 mode=0755)
> ```
> 
> I think that is the user change for the auth worker.

Huh, in /run? Is that getting created by nixos-mailserver?
