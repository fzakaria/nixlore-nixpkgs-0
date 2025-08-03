From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installShellFiles: Add nushell support to installShellCompletion
Date: Sun, 03 Aug 2025 22:54:11 +0000
Message-ID: <428168.r3082383767@nixpkgs.nixlore.dev>
In-Reply-To: <428168@nixpkgs.nixlore.dev>
References: <428168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428168#pullrequestreview-3082383767
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TODO: Actually integrate these completions with NixOS

My understanding is that this would require farming symlinks into a directory in the [`vendor-autoload-dirs`](https://www.nushell.sh/book/configuration.html#configuration-overview) list, right?

This autoloading functionality is also somewhat new it seems. Are there a lot of applications out there providing nushell completions? At least clap seems to provide the `clap_complete_nushell` and some applications do use it (e.g. [`git-absorb`](https://github.com/tummychow/git-absorb/blob/696db7b3df90327734711a6f017c8e0d19518548/src/main.rs#L6)).
