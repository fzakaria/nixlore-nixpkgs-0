From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/facter: add core library and system detection
Date: Tue, 21 Oct 2025 15:58:50 +0000
Message-ID: <454237.c3427404639@nixpkgs.nixlore.dev>
In-Reply-To: <454237@nixpkgs.nixlore.dev>
References: <454237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454237#issuecomment-3427404639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with:

```
$ nix-build --eval-system aarch64-linux -A nixos-facter.tests
$ nix-build --eval-system x86_64-linux -A nixos-facter.tests
```
