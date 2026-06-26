From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yafc-ce: fails to launch on aarch64-darwin
Date: Fri, 26 Jun 2026 17:26:20 +0000
Message-ID: <530072.c4811840825@nixpkgs.nixlore.dev>
In-Reply-To: <530072@nixpkgs.nixlore.dev>
References: <530072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530072#issuecomment-4811840825
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stevecheckoway I've made a [super simple patch](https://github.com/NixOS/nixpkgs/compare/master...TheColorman:nixpkgs:yafc-ce-fix-darwin-builds) that disables the osx lib copy part of the build process, what happens if you try to run that? I would expect it to complain about missing libraries now.
`nix run github:TheColorman/nixpkgs/yafc-ce-fix-darwin-builds`
