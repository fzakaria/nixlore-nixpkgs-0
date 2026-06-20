From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ly: v1.1.x fails to launch with error `etc/ly/setup.sh doesn't exist`
Date: Sat, 20 Jun 2026 01:17:13 +0000
Message-ID: <438679.c4755837124@nixpkgs.nixlore.dev>
In-Reply-To: <438679@nixpkgs.nixlore.dev>
References: <438679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438679#issuecomment-4755837124
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't a good idea to add `setup.sh` to `etc`. `setup_cmd` can be set in `config.ini` to print `setup.sh` path. I think it is better to point the one in nix store for the `setup.sh`, which must be included in the ly drv.

(I'm not using ly any more even if I'm still a maintainer. I can review your PRs. Send patches are welcome.)
