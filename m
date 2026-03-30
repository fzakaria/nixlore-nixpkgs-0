From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 30 Mar 2026 18:38:40 +0000
Message-ID: <500271.c4157283025@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4157283025
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dblsaiko I think this also might need adjusting https://github.com/NixOS/nixpkgs/blob/b63fe7f000adcfa269967eeff72c64cafecbbebe/pkgs/by-name/do/dovecot/generic.nix#L37  so that `dovecot_pigeonhole` is pulled in with the correct version?
