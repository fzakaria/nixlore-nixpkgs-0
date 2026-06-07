From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: unable to use opensc-pkcs11.so
Date: Sun, 07 Jun 2026 16:50:31 +0000
Message-ID: <529117.c4643312293@nixpkgs.nixlore.dev>
In-Reply-To: <529117@nixpkgs.nixlore.dev>
References: <529117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529117#issuecomment-4643312293
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try with 10.3p1 (the latest)? We added these patches for 10.2 which you appear to be using.

I guess we need to clear them out of the source because this bug was fixed and we pushed to 10.3 on all ssh implementations.

https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/tools/networking/openssh/common.nix#L76
