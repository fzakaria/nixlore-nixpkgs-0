From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: fix fetchCargoVendor path
Date: Wed, 25 Mar 2026 23:37:31 +0000
Message-ID: <503035.c4130523827@nixpkgs.nixlore.dev>
In-Reply-To: <503035@nixpkgs.nixlore.dev>
References: <503035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503035#issuecomment-4130523827
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Working as expected aside from this, LGTM

Thanks for taking a look at this!

> On my first run after building I got this:
> 
> ```
> Non-C locale detected. This is not supported.
> Call 'setlocale(LC_NUMERIC, "C");' in your code.
> 
> thread 'main' (253521) panicked at src/player/mod.rs:170:10:
> Failed to create mpv: Null
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> However I am unable to reproduce this anymore, so I believe it's an upstream issue, and is unrelated to the changes here.

Yeah, I'm familiar with the issue, it's unrelated to the changes here. I haven't been able to reproduce it consistently yet either, unfortunately, but I'll see what I can do.
