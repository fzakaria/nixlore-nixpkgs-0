From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Tue, 09 Jun 2026 23:11:53 +0000
Message-ID: <527809.c4664929975@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4664929975
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that darwin builds are failing on my CI too, so maybe this is a bug in the npm fetcher implementation. I will look into this when I get some time.
Error on darwin:
```
error: hash mismatch in fixed-output derivation '/nix/store/3gxkx5xvgh7gps2msrvbcml78xbsls68-super-productivity-deps-18.9.1.drv':
           specified: sha256-xfLhEfVH/JyTXqfaZCtTYjaNdhQaX43TC7NYDZ8qJ8U=
              got:    sha256-DsG8LWM5Yel4WhWF9HAGKbbbsQ2RJOb5M5h5hVvoGdM=
```
