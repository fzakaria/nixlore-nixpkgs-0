From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: Fix on Darwin
Date: Fri, 05 Jun 2026 03:46:54 +0000
Message-ID: <524614.c4627909375@nixpkgs.nixlore.dev>
In-Reply-To: <524614@nixpkgs.nixlore.dev>
References: <524614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524614#issuecomment-4627909375
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A directx-shader-compiler` on x86_64-darwin (Intel Mac, macOS 15.6.1 Sequoia, nixpkgs master + this PR):

```
:white_check_mark: directx-shader-compiler — built clean
```

Should unstick the queued ofborg-darwin checks.
