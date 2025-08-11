From: "AntonLydike" <AntonLydike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: Missing release/COOKIE crashes plausible cli
Date: Mon, 11 Aug 2025 09:01:37 +0000
Message-ID: <432747.c3173840587@nixpkgs.nixlore.dev>
In-Reply-To: <432747@nixpkgs.nixlore.dev>
References: <432747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432747#issuecomment-3173840587
X-GitHub-Login: AntonLydike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to just be passed to elixir as the `--cookie` cli flag:

```
--cookie COOKIE              Sets a cookie for this distributed node
```

Should be safe to fill with a random stable value.
