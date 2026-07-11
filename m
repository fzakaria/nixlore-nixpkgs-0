From: "xaltsc" <xaltsc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: modernize
Date: Sat, 11 Jul 2026 13:07:58 +0000
Message-ID: <540637.c4946112606@nixpkgs.nixlore.dev>
In-Reply-To: <540637@nixpkgs.nixlore.dev>
References: <540637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540637#issuecomment-4946112606
X-GitHub-Login: xaltsc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked at it yet, but, `kalamine` being a tool to generate `xkb` keymaps, it would be nice to be able to use it as a `nativeBuildInput` to generate such keymaps, via hooks (cf the `cmake` package), in derivations. This may be out of scope and worth another PR though.

Thanks for your work btw.
