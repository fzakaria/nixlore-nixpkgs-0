From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 31 Mar 2026 00:46:44 +0000
Message-ID: <500271.c4159069294@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4159069294
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still defaults to `2_3` even when `generic.nix` is called with `2.4.*`?. https://github.com/NixOS/nixpkgs/blob/b63fe7f000adcfa269967eeff72c64cafecbbebe/pkgs/by-name/do/dovecot_pigeonhole/generic.nix#L13
