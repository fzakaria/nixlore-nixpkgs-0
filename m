From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: fix empty node_modules directory
Date: Fri, 26 Sep 2025 23:54:34 +0000
Message-ID: <445975.c3340825245@nixpkgs.nixlore.dev>
In-Reply-To: <445975@nixpkgs.nixlore.dev>
References: <445975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445975#issuecomment-3340825245
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is yet another PNPM issue: [pnpm/pnpm#8307](https://github.com/pnpm/pnpm/issues/8307)
> 
> I think the most we can do about the closure size is remove big packages manually, similarly to
> 
> https://github.com/NixOS/nixpkgs/blob/c8d65c8d1bb073d53b6e88b6dff4950a20992b96/pkgs/by-name/n8/n8n/package.nix#L75
> . Do you want to do that or should I?

Were you wanting to hold off on merge or just merge this to hotfix and handle that separately?
