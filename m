From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmark3: 4.21128 -> 4.23346
Date: Fri, 07 Aug 2026 18:40:50 +0000
Message-ID: <541541.r4885645848@nixpkgs.nixlore.dev>
In-Reply-To: <541541@nixpkgs.nixlore.dev>
References: <541541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541541#pullrequestreview-4885645848
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> download from the cache

This failed

> build yourself

Works. Tested:
```
├ bin/pm3-flash-all
└ bin/proxmark3
  ├ hw connect -p /dev/ttyACM0
  ├ hf search
  └ lf search
```


@emilytrau 
@nyanotech (great name BTW 🐱)

Reviewed-by: Merikei <Merikei@users.noreply.github.com>
