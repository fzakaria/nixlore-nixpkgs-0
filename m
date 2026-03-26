From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixtamal:_1.1.4_=E2=86=92_1.1.5;_multi-output_d?= =?utf-8?q?erivation?=
Date: Thu, 26 Mar 2026 08:27:43 +0000
Message-ID: <501660.c4132639970@nixpkgs.nixlore.dev>
In-Reply-To: <501660@nixpkgs.nixlore.dev>
References: <501660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501660#issuecomment-4132639970
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping from my user config

```console
$ man nixtamal-manifest
No manual entry for nixtamal-manifest
$ nix shell https://github.com/NixOS/nixpkgs/archive/845fd0d8f12f89bc5ea26e0e4eb4552e01991bf0.tar.gz#nixtamal --command man nixtamal-manifest
```

This works (`nix command`’s `nix shell`)

```console
$  nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/845fd0d8f12f89bc5ea26e0e4eb4552e01991bf0.tar.gz -p nixtamal --run 'LANG=C man nixtamal'
```

This does not (`nix-shell`)
