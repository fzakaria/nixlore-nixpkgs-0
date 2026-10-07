From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus-prime-lite: fix downloads with new baseURL and UA
Date: Wed, 07 Oct 2026 12:33:43 +0000
Message-ID: <571297.c6037993928@nixpkgs.nixlore.dev>
In-Reply-To: <571297@nixpkgs.nixlore.dev>
References: <571297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571297#issuecomment-6037993928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also put a correct `meta.homepage` url:

```nix
    homepage = "https://www.altera.com/downloads/fpga-development-tools/quartus-prime-lite-current";
```
