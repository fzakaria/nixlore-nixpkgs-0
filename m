From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: Font rendering broken on aarch64 machines, may affect all flutter apps
Date: Mon, 19 Oct 2026 23:42:35 +0000
Message-ID: <573374.c6279805530@nixpkgs.nixlore.dev>
In-Reply-To: <573374@nixpkgs.nixlore.dev>
References: <573374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573374#issuecomment-6279805530
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> any sense of:
> 
>     1. are all flutter apps broken for aarch64
> 
>     2. is it just some of the flutter builders (default +- a named version)
> 
>     3. Can we find a good ref when this used to work so that we could binary search to find when it broke?

All Flutter apps on aarch64 I believe, that use a fontconfig font, instead of default Flutter font. I don't think it's Nix-specific either.

I don't believe it ever worked properly on aarch64.

The course of action here is probably just wait for Flutter 3.50, I believe it will be out in a few weeks.
