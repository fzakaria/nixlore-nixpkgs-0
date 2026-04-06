From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftlint: add shell completions support
Date: Mon, 06 Apr 2026 07:11:23 +0000
Message-ID: <506815.r4060764199@nixpkgs.nixlore.dev>
In-Reply-To: <506815@nixpkgs.nixlore.dev>
References: <506815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506815#pullrequestreview-4060764199
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works well with fish shell. Thanks!
```console
$ nix shell github:NixOS/nixpkgs/7f23d3254c381c912f1e2a019b0da6e3149f84c2#swiftlint
$ which swiftlint
/nix/store/dyvdkykcq85a0sj4q3czwcfvgaivcl41-swiftlint-0.62.1/bin/swiftlint
$ source /nix/store/dyvdkykcq85a0sj4q3czwcfvgaivcl41-swiftlint-0.62.1/share/fish/vendor_completions.d/swiftlint.fish 
```
https://github.com/user-attachments/assets/30c879a4-924c-4580-8c97-6ffde4fc7195

Works with bash too

https://github.com/user-attachments/assets/b95b8db4-bf09-4851-a445-50cd1747962f

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
