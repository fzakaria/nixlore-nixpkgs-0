From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 09:21:47 +0000
Message-ID: <448238.c3368064208@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3368064208
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I came up with a good (and more general) solution but it will take me a while to implement.
The idea is to specify
```
secretSettings.".oauth.clientSecret" = "/path/to/secret";
```
where `.oauth.clientSecret` is a [JQ object identifier-index](https://jqlang.org/manual/#object-identifier-index).

Anyway, it's not nice that nobody made their own PR addressing https://github.com/NixOS/nixpkgs/issues/369379 but now people complain about my solution.
