From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nebula: add PKCS#11 support with passthru tests
Date: Sun, 07 Dec 2025 11:36:29 +0000
Message-ID: <468346.c3621938603@nixpkgs.nixlore.dev>
In-Reply-To: <468346@nixpkgs.nixlore.dev>
References: <468346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468346#issuecomment-3621938603
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit unsure how to build this with withPkcs11=false?

The following doesn't seem to work:

```
[nix-shell:~/git/NixOS/nixpkgs]$ nix-build -A nebula --arg withPkcs11 false
/nix/store/vfflgmlczwd9gxpfax2apmjhij1iivsg-nebula-1.10.0

[nix-shell:~/git/NixOS/nixpkgs]$ nix-build -A nebula --arg withPkcs11 true
/nix/store/vfflgmlczwd9gxpfax2apmjhij1iivsg-nebula-1.10.0
```
