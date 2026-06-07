From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: improve eval warn of removed options for using Dovecot 2.3
Date: Sun, 07 Jun 2026 23:56:45 +0000
Message-ID: <529144.c4644484437@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144#issuecomment-4644484437
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> remove the default settings in the module
>
> Is changing the default value of option being considered as a breaking change?

Strictly, yes. However, at least removing the maildir_copy_with_hardlinks option definition I think is unlikely to break something in practice. auth_mechanisms is more critical.
