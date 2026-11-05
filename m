From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 6.4.0 -> 6.4.2
Date: Thu, 05 Nov 2026 20:30:01 +0000
Message-ID: <577150.c6668528010@nixpkgs.nixlore.dev>
In-Reply-To: <577150@nixpkgs.nixlore.dev>
References: <577150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577150#issuecomment-6668528010
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, no, still failing on `python3.14-filelock-4.2.4`. Not sure why this is happening.

filelock is one of a handful of Python packages (mypy is another) that I have to build by itself, or it is likely to fail in its check phase. I have no idea why.
