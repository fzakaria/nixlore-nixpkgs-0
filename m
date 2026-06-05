From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustdesk
Date: Fri, 05 Jun 2026 09:01:54 +0000
Message-ID: <527155.c4629826791@nixpkgs.nixlore.dev>
In-Reply-To: <527155@nixpkgs.nixlore.dev>
References: <527155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527155#issuecomment-4629826791
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce the build failure in 26.05 (`nixos-26.05.1183.6b316287bae2`):

```console
NIXPKGS_ALLOW_UNFREE=1 nix build github:NixOS/nixpkgs/6b316287bae2#rustdesk --impure
```

Your host is on 25.11 (`25.11.20260518.687f05a`), are you sure you are not pulling from an outdated `nixpkgs` channel?
