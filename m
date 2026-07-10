From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immichframe: add version attribute
Date: Fri, 10 Jul 2026 02:28:30 +0000
Message-ID: <540097.c4931420720@nixpkgs.nixlore.dev>
In-Reply-To: <540097@nixpkgs.nixlore.dev>
References: <540097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540097#issuecomment-4931420720
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ask more nicely, and treat the people you're around as if they're worth something.

I agree, saying

> I don't have time to argue.

was too brusque and I'm sorry for that!
I hope the diff above shows why I think it's a cleaner solution but I actually think that putting everything in one derivation using `npmConfigHook` and `npmRoot` would be best.
