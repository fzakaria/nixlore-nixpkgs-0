From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Thu, 26 Mar 2026 12:20:58 +0000
Message-ID: <500271.c4134227845@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4134227845
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kfiz: Yes, Dovecot compiles scripts as needed. And with 2.4 you can tell it where to put the compiled files (for example in a temp dir) with [sieve_script_bin_path](https://doc.dovecot.org/2.4.0/core/summaries/settings.html#sieve_script_bin_path) instead of next to the source file which of course won't work when it's a file in the store.

See for example https://git.dblsaiko.net/systems/tree/configurations/polaris/dovecot.nix#n120
