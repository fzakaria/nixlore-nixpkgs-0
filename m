From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqalculate: 5.10.0 -> 5.11.0
Date: Mon, 25 May 2026 21:24:08 +0000
Message-ID: <524129.c4537326296@nixpkgs.nixlore.dev>
In-Reply-To: <524129@nixpkgs.nixlore.dev>
References: <524129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524129#issuecomment-4537326296
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updateScript is not needed at all. Clearly r-ryantm is updating these packages right on time very soon after upstream releases new versions. See also:

<https://github.com/NixOS/nixpkgs/pull/502056>

I won't mind merging your PR, but I strongly prefer there wouldn't be an updateScript here since it has no value.

P.S I didn't get an email notification from nixpkgs-ci[bot] requesting me to review your PR. I think this is due to the usage of curly braces in the commit messages. Ideally the bot should have notified me, but it is worth mentioning.
