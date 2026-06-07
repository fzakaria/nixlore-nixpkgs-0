From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: improve eval warn of removed options for using Dovecot 2.3
Date: Sun, 07 Jun 2026 23:42:03 +0000
Message-ID: <529144.c4644451246@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144#issuecomment-4644451246
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maildir_copy_with_hardlinks

It's both defaults to `true` in the module and upstream.

https://doc.dovecot.org/2.4.4/core/summaries/settings.html#maildir_copy_with_hardlinks
https://github.com/NixOS/nixpkgs/blob/9b696460ac78b5ccfc17c854d8c976f20456e943/nixos/modules/services/mail/dovecot.nix#L417-L418

https://doc.dovecot.org/2.3/configuration_manual/mail_location/Maildir/#core_setting-maildir_copy_with_hardlinks
https://github.com/NixOS/nixpkgs/blob/535f3e6942cb1cead3929c604320d3db54b542b9/nixos/modules/services/mail/dovecot.nix#L150

> remove the default settings in the module

Is changing the default value of option being considered as a breaking change?
