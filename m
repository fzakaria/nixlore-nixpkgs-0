From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 8.0.0 -> 8.0.1
Date: Wed, 30 Jul 2025 02:21:54 +0000
Message-ID: <429136.c3134660217@nixpkgs.nixlore.dev>
In-Reply-To: <429136@nixpkgs.nixlore.dev>
References: <429136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429136#issuecomment-3134660217
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I find it slightly odd for upstream to change[1](#user-content-fn-1-82559f5f061f572528f1fe9eb140844c) the go module paths in a patch release (8.0.1) but sure /shrug
> 
> Either way, thanks :)
> 
> ```shell
> # nix-build -A forgejo-runner.tests --system x86_64-linux
> /nix/store/p47l8c3qah80v8vjv83lxksgxmfl6x3h-vm-test-run-forgejo-sqlite3
> 
> # nix-build -A forgejo-runner.tests --system aarch64-linux
> /nix/store/3iib3af4lf0nfrlh6z92mzami28n2knl-vm-test-run-forgejo-sqlite3
> ```
> 
> ## Footnotes
> 
>     1. https://code.forgejo.org/forgejo/runner/pulls/747 [↩](#user-content-fnref-1-82559f5f061f572528f1fe9eb140844c)

💯 felt very strange
