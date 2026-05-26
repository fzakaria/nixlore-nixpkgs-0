From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 26 May 2026 08:39:49 +0000
Message-ID: <517991.c4542241057@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4542241057
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seeing this off of `nixosTests.tzpfms`:

Leftover base config for tzpfms. I have this fixed up / passing now

```console
$ nix-build -A nixosTests.tzpfms
/nix/store/7cgxk0zpngws2fk1sr1ay981m0a4b18s-vm-test-run-tzpfms
```
