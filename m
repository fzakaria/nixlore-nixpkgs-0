From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monero: systemd service sandboxing configuration
Date: Tue, 31 Mar 2026 05:47:42 +0000
Message-ID: <499861.c4160085969@nixpkgs.nixlore.dev>
In-Reply-To: <499861@nixpkgs.nixlore.dev>
References: <499861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499861#issuecomment-4160085969
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> MemoryDenyWriteExecute causes monerod to crash.

Uhm, It looks like randomx (PoW) does in fact uses WX memory:

https://github.com/tevador/RandomX/blob/master/src/virtual_memory.c#L53
