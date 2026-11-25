From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pip: unvendor dependencies
Date: Wed, 25 Nov 2026 17:21:26 +0000
Message-ID: <580509.c7169385550@nixpkgs.nixlore.dev>
In-Reply-To: <580509@nixpkgs.nixlore.dev>
References: <580509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580509#issuecomment-7169385550
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should be able to fix the latter by adding pytest-socket.

I already tried, it does not fix it completely nearly every test still fails, I also tried to update the checkdependencies to mirror pyproject.toml but it did not work either.

Do the packages still fail because of nodejs-slim on your side?
