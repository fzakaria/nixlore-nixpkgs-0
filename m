From: "magnostherobot" <magnostherobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vips: cannot include vips/vips.h in C project
Date: Mon, 29 Jun 2026 00:37:25 +0000
Message-ID: <536346.c4828036152@nixpkgs.nixlore.dev>
In-Reply-To: <536346@nixpkgs.nixlore.dev>
References: <536346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536346#issuecomment-4828036152
X-GitHub-Login: magnostherobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to use `pkg-config` to source the headers for compiling vips 🙃 There's an [example in the docs](https://www.libvips.org/API/8.17/using-from-c.html#example) that uses `pkg-config`. Including the `pkg-config` call in a Makefile fixes this. My bad!
