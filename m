From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: fix build
Date: Sat, 16 May 2026 13:46:13 +0000
Message-ID: <520925.c4467034465@nixpkgs.nixlore.dev>
In-Reply-To: <520925@nixpkgs.nixlore.dev>
References: <520925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520925#issuecomment-4467034465
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ch1keen can I trouble you for a review? :)

I thought about using an `xargs` pipe instead, but `xargs` would still end up running `rm` with 0 arguments, unless we call it with [`-I`](https://man7.org/linux/man-pages/man1/xargs.1.html#:~:text=I%20replace-str), which seemed like a more obscure solution than the while loop to me.
