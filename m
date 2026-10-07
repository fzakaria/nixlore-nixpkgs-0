From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 5.13.0 -> 5.13.1
Date: Wed, 07 Oct 2026 11:16:29 +0000
Message-ID: <571269.c6036774713@nixpkgs.nixlore.dev>
In-Reply-To: <571269@nixpkgs.nixlore.dev>
References: <571269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571269#issuecomment-6036774713
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review. I ran `qalc` 5.13.1 from this PR by hand in a terminal:

- `2+2*3` → 8
- `100 km/h to m/s` → 27.78 m/s
- `30 °C to °F` → 86 °F
- `solve(x^2-5x+6=0)` → [3 2]
- `100 EUR to USD` → asked to update the exchange rates, downloaded them and gave 112.69 $

All of that behaves as I expect and the same as the version I use daily.

One correction to the description: the scripted comparison was against 5.12.0 (what my system has), not 5.13.0, and one of its 25 expressions (`15% of 240`) is not valid qalc syntax, so it only showed that both versions print the same error. I have reworded that line.

(English is not my first language; Claude helped me translate this.)
