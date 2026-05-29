From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types.nullOr: implement v2 check & merge
Date: Fri, 29 May 2026 19:37:03 +0000
Message-ID: <525519.c4579176805@nixpkgs.nixlore.dev>
In-Reply-To: <525519@nixpkgs.nixlore.dev>
References: <525519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525519#issuecomment-4579176805
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting i would not have guessed this is actually that load-bearing.

`builtins.partition` and `all`  should have the same time complexity. At least that's how we documented them ^

https://noogle.dev/f/builtins/partition/
https://noogle.dev/f/builtins/all/

Though partition creates an extra wrapping attribute set.
