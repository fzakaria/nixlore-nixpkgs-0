From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: Pass `--no-run-if-empty` to xargs to prevent running `chmod` without args
Date: Fri, 30 Jan 2026 11:13:26 +0000
Message-ID: <485258.r3727680674@nixpkgs.nixlore.dev>
In-Reply-To: <485258@nixpkgs.nixlore.dev>
References: <485258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485258#pullrequestreview-3727680674
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Can you give an example package that is broken without this?

From the manpage:
> This option is a GNU extension.

I'm not sure which coreutils/find package we ship to other platforms, testing it on darwin or bsd would be nice.
