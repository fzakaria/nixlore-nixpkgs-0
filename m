From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] build-support/php: improve PHP builder stability
Date: Wed, 10 Dec 2025 19:28:01 +0000
Message-ID: <459254.c3638635906@nixpkgs.nixlore.dev>
In-Reply-To: <459254@nixpkgs.nixlore.dev>
References: <459254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459254#issuecomment-3638635906
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have 1 failure on local:
```
error: hash mismatch in fixed-output derivation '/nix/store/dm8nakg9nvf9jirjd1dxlg8qm4hgfmz2-bookstack-composer-vendor-25.11.6.drv':
         specified: sha256-7T2pdzjqkT0bRw1d7IVVFHjJ22qKNj4czf5q8Xbs/aw=
            got:    sha256-tuVei2GRTrYyJQtX7Y7A4pgCjqhS+xjaH1FoCwjrHUg=
error: 1 dependencies of derivation '/nix/store/w5rfnhh7b7c6kykp2nnym7ggjg3bx528-bookstack-25.11.6.drv' failed to build
```
