From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yafc-ce: fails to launch on aarch64-darwin
Date: Fri, 26 Jun 2026 18:40:16 +0000
Message-ID: <530072.c4812424285@nixpkgs.nixlore.dev>
In-Reply-To: <530072@nixpkgs.nixlore.dev>
References: <530072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530072#issuecomment-4812424285
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @TheColorman,

Thank you for looking at this!

When I run it, I get the following Nix error.
```console
$ nix run github:TheColorman/nixpkgs/yafc-ce-fix-darwin-builds
error: flake 'github:TheColorman/nixpkgs/yafc-ce-fix-darwin-builds' does not provide attribute 'apps.aarch64-darwin.default', 'defaultApp.aarch64-darwin', 'packages.aarch64-darwin.default' or 'defaultPackage.aarch64-darwin'
```
