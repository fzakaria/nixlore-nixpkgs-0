From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.162.0 -> 3.185.0
Date: Tue, 22 Jul 2025 18:59:32 +0000
Message-ID: <426707.c3104402671@nixpkgs.nixlore.dev>
In-Reply-To: <426707@nixpkgs.nixlore.dev>
References: <426707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426707#issuecomment-3104402671
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Please update the hashes for packages that use `pulumi.src` (i.e. pulumi-go, pulumi-nodejs and pulumi-python). You can do this automatically by running
```shell
nix-shell maintainers/scripts/update.nix --argstr package pulumi
```
(or `nix` command)
```shell
nix develop --file maintainers/scripts/update.nix --argstr package pulumi
```
And then manually add skipped tests.
