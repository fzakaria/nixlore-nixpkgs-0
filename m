From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: improve eval warn of removed options for using Dovecot 2.3
Date: Sun, 07 Jun 2026 14:26:19 +0000
Message-ID: <529144.c4642951097@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144#issuecomment-4642951097
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option `enableImap` in `25.11` defaults to `true`: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/mail/dovecot.nix#L293, should the `protocols.imap` also defaults to `true`?
