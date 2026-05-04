From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dephell: mark as broken on linux
Date: Mon, 04 May 2026 19:11:35 +0000
Message-ID: <516600.r4222758162@nixpkgs.nixlore.dev>
In-Reply-To: <516600@nixpkgs.nixlore.dev>
References: <516600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516600#pullrequestreview-4222758162
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package isn't broken on darwin, so wouldn't this technically be a breaking change?

https://hydra.nixos.org/job/nixpkgs/unstable/cargo-dephell.aarch64-darwin
https://hydra.nixos.org/job/nixpkgs/unstable/cargo-dephell.x86_64-darwin

(Breaking changes are currently restricted according to the [release schedule](https://github.com/NixOS/nixpkgs/issues/503391).)
