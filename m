From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix passthru override
Date: Mon, 08 Sep 2025 13:01:24 +0000
Message-ID: <440938.r3196441128@nixpkgs.nixlore.dev>
In-Reply-To: <440938@nixpkgs.nixlore.dev>
References: <440938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440938#pullrequestreview-3196441128
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this looks ugly as sin and falls afoul of the recently merged advice to [not make use of `overrideAttrs` in Nixpkgs](https://github.com/NixOS/nixpkgs/pull/421201).

That said, it does indeed fix the `passthru` override. I'll whip up a short PR to make this look a little better.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
