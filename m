From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs_26
Date: Sat, 20 Jun 2026 14:47:15 +0000
Message-ID: <533619.c4758575570@nixpkgs.nixlore.dev>
In-Reply-To: <533619@nixpkgs.nixlore.dev>
References: <533619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533619#issuecomment-4758575570
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after [#532876](https://github.com/NixOS/nixpkgs/pull/532876) landed on 26.05, nodejs 26.3.1 fails to build on aarch64-darwin/x86_64-darwin:
> 
>   * https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/nodejs_26.aarch64-darwin
>   * https://hydra.nixos.org/job/nixpkgs/nixpkgs-26.05-darwin/nodejs_26.x86_64-darwin

It's showing as queued rather than as failed, or am I missing something? FWIW I can't reproduce locally on aarch64-darwin, it builds successfully
