From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: stop using deprecated --replace argument
Date: Fri, 29 May 2026 12:24:04 +0000
Message-ID: <524451.c4574948484@nixpkgs.nixlore.dev>
In-Reply-To: <524451@nixpkgs.nixlore.dev>
References: <524451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524451#issuecomment-4574948484
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reasoning was:

`--replace-quiet` for the python2 shebangs, as we don't really care if they get removed at some point (though maybe we do, as then that patch can be removed).

And `--replace-warn` as if `GCC_CMD` gets removed it *could* cause issues during building.

But using `--replace-warn` for both might be better.
