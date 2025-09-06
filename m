From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: 29.4 -> 30.2
Date: Sat, 06 Sep 2025 05:57:54 +0000
Message-ID: <440245.c3261132032@nixpkgs.nixlore.dev>
In-Reply-To: <440245@nixpkgs.nixlore.dev>
References: <440245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440245#issuecomment-3261132032
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is based on @juuyokka's work, it needs to include `Co-authored-by: lactose <lactose@allthingslinux.org>` in the commit trailers.

done.

> Non-blocking:
>
> Is the `stdbool.h` change still required? Our Darwin toolchain is more normal there days so I'd hope that it wouldn't be, but I don't have full context.

Me neither, so I just removed it and the package still built successfully. Thanks.

> I would recommend signing up to maintain the package if switching to a fork since it doesn't seem to get much attention at present.

Actually had done that in `sources.nix` , but had forgotten to add myself to `maintainers-list.nix`. That's why I was getting CI errors at some point earlier.
