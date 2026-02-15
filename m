From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: drop packages unmaintained upstream
Date: Sun, 15 Feb 2026 22:06:37 +0000
Message-ID: <490832.c3905269789@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832#issuecomment-3905269789
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already have a policy for removing maintainers, so it's probably good to have something similar for packages :)

The maintainer removal is motivated by keeping accurate data on package maintenance, e.g., to make the `needs: reviewer` label useful. Organization members also have some additional rights in the repo, like requesting reviews or closing PRs, so there are some security implications for it as well. Unmaintained packages don't pose many problems.

> You could use the GitHub search and search for the package. It's not too representative, but it can give an idea of the usage.

I don't think having something like "has fewer than X hits on GitHub" is a sensible rule for assessing package usage. For one thing, it probably discriminates against packages primarily used by other forge users.
