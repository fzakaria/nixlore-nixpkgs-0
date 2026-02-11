From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xpadneo: add module parameter configuration options
Date: Wed, 11 Feb 2026 00:49:10 +0000
Message-ID: <489253.c3881530533@nixpkgs.nixlore.dev>
In-Reply-To: <489253@nixpkgs.nixlore.dev>
References: <489253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489253#issuecomment-3881530533
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the changes @dyegoaurelio! Just from a quick look over the diff, the implementation looks good to me, but would you be willing to generalize it to match RFC42: https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md.

Specifying a separate `mkOption` for each possible upstream option makes it easier to discover the options, though it's not as flexible, and increases the maintenance overhead (needing to manually keep this in sync with each new release).
