From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jmol: 16.3.47 -> 16.3.49
Date: Tue, 24 Feb 2026 19:36:52 +0000
Message-ID: <489629.c3954312978@nixpkgs.nixlore.dev>
In-Reply-To: <489629@nixpkgs.nixlore.dev>
References: <489629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489629#issuecomment-3954312978
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like 16.3.49 was re-released a day after:
```
error: hash mismatch in fixed-output derivation '/nix/store/s0cqgq5ndxb8wlh40vsf3hjsry5biczz-Jmol-16.3.49-binary.tar.gz.drv':
         specified: sha256-rVEl9FhZPoKJaj95vIREidSgG+VIDL2JrHLXapEIsAA=
            got:    sha256-OOHqRgkgG51o8mxo7lDAEQeCFoBSxdwdX72CUYdmRKw=
```
Indeed, https://sourceforge.net/p/jmol/mailman/jmol-users/ shows two release commits. Upstream has done this before (#329937), so I'm not too concerned.
