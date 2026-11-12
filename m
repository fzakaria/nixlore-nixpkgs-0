From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: 1.0.7 -> 1.0.8
Date: Thu, 12 Nov 2026 21:06:47 +0000
Message-ID: <587029.c6835954933@nixpkgs.nixlore.dev>
In-Reply-To: <587029@nixpkgs.nixlore.dev>
References: <587029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587029#issuecomment-6835954933
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if this should have been merged, there was at least 1 failing test between `1.0.7` and `1.0.8` on `x86_64-linux`:
> 
> ```
> write_slots_bound_the_account_split
> ```
> 
> But did not observe any failure on `aarch64-linux`. Didn't try on `aarch64-darwin`.

Ah I missed that, is this flaky?
