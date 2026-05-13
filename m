From: "alejandroqh" <alejandroqh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] term39: init at 1.5.1
Date: Wed, 13 May 2026 14:31:49 +0000
Message-ID: <496895.c4442063600@nixpkgs.nixlore.dev>
In-Reply-To: <496895@nixpkgs.nixlore.dev>
References: <496895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496895#issuecomment-4442063600
X-GitHub-Login: alejandroqh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GraysonTinker I added to package.nix:

```nix
22
23    nativeBuildInputs = [
24      pkg-config
25 +    rustPlatform.bindgenHook
26    ];
27
```
 
this should fix this problem in linux. Thanks for the support.
