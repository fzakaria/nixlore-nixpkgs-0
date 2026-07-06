From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-render-docs: extend admonition support
Date: Mon, 06 Jul 2026 12:51:16 +0000
Message-ID: <538502.c4892988227@nixpkgs.nixlore.dev>
In-Reply-To: <538502@nixpkgs.nixlore.dev>
References: <538502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538502#issuecomment-4892988227
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  perhaps a treefmt-based markdown linter or similar.

This means we need to implement another parser for the sake of linting. nrd syntax is nrd specific its not as trivial to say whats syntax style is allowed and what not.

We could also invert the default, make the flag: `--no-gfm-admonitions` which nixpkgs uses for now. So downstream users benefit immediately.
