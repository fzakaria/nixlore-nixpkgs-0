From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: various group membership fixes
Date: Sat, 19 Sep 2026 03:00:00 +0000
Message-ID: <550923.c5738842334@nixpkgs.nixlore.dev>
In-Reply-To: <550923@nixpkgs.nixlore.dev>
References: <550923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550923#issuecomment-5738842334
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My paperless service is in an infinite restart loop, and I took a look at the module again - for some reason this PR is missing some changes I'm almost positive I made. The module still uses `config.users.users.${cfg.user}.group` instead of the `cfg.group` option. Should I open a new PR?

Edit: I dug into my local dev state and managed to find the changes I was thinking of. They must have been lost somewhere along the line, I'm not sure exactly how.
