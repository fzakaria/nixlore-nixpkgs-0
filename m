From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lirc: split outputs, and patch several FHS issues
Date: Mon, 23 Feb 2026 11:16:55 +0000
Message-ID: <493000.c3944159124@nixpkgs.nixlore.dev>
In-Reply-To: <493000@nixpkgs.nixlore.dev>
References: <493000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493000#issuecomment-3944159124
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a bit hard, but I managed to split the `$lib` output - which will make most of the packages in Nixpkgs that depend on `lirc` only reference `lirc.lib` - greatly reducing the closure size of it.
