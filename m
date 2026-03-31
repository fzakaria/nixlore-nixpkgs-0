From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 31 Mar 2026 00:19:02 +0000
Message-ID: <500271.c4158964971@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4158964971
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dblsaiko I think this also might need adjusting
> 
> https://github.com/NixOS/nixpkgs/blob/b63fe7f000adcfa269967eeff72c64cafecbbebe/pkgs/by-name/do/dovecot/generic.nix#L37
> 
> so that `dovecot_pigeonhole` is pulled in with the correct version?

It is overriden with the correct versions since https://github.com/NixOS/nixpkgs/pull/500892:

https://github.com/NixOS/nixpkgs/blob/4742239628099e7aadd1098258b0676410d01ad3/pkgs/top-level/all-packages.nix#L8073-L8081
