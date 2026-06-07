From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] otterwiki: init at 2.20.6, add module and test
Date: Sun, 07 Jun 2026 13:17:25 +0000
Message-ID: <440513.c4642787341@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513#issuecomment-4642787341
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting @h7x4:
> I really think this should be it's own PR... It sucks a bit to split it when one PR depends on the other, meaning one kinda have to wait for the other. But I think it would be good to have some more eyes on gunicorn in particular, because it will be used by other modules around in nixpkgs.

Since the current pull request has been stuck for a while, I extracted the gunicorn part to another PR as you suggested: https://github.com/NixOS/nixpkgs/pull/529128
