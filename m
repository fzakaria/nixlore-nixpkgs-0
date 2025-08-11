From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: Missing release/COOKIE crashes plausible cli
Date: Mon, 11 Aug 2025 08:44:06 +0000
Message-ID: <432747.c3173787881@nixpkgs.nixlore.dev>
In-Reply-To: <432747@nixpkgs.nixlore.dev>
References: <432747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432747#issuecomment-3173787881
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the plausible-ce 3.0.1 docker container, the COOKIE file can be read like this:

```
docker run --rm -it ghcr.io/plausible/community-edition:v3.0.1 cat releases/COOKIE
BM4DYSJWOEL2IH3FEXXIE5YEI74O3EPJB72DKRGEZD4FIC6635JA====
```

I have not yet been able to find out what the purpose of this file is though.
