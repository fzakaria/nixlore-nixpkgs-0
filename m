From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zettlr: 3.4.4 -> 4.1.0
Date: Tue, 20 Jan 2026 23:15:49 +0000
Message-ID: <482097.c3775389340@nixpkgs.nixlore.dev>
In-Reply-To: <482097@nixpkgs.nixlore.dev>
References: <482097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482097#issuecomment-3775389340
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you like to maintain this? I used to use this quite a lot, but now days I just use vscode with markdown plugins as it's just easier to manage. 3.4.4 is from 2025-04-16 :skull:

I would also recommend putting in:
``` nix
passthru.updateScript = nix-update-script { };
```

so that the bot can create update MRs automatically, if you don't want to maintain it, I can do it, but I don't use zettlr anymore like I said, so I won't know if anything breaks.
