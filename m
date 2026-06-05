From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: 224 -> 230
Date: Fri, 05 Jun 2026 03:46:51 +0000
Message-ID: <525623.c4627909198@nixpkgs.nixlore.dev>
In-Reply-To: <525623@nixpkgs.nixlore.dev>
References: <525623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525623#issuecomment-4627909198
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A llama-swap` on x86_64-darwin (Intel Mac, macOS 15.6.1 Sequoia, nixpkgs master + this PR):

```
:white_check_mark: llama-swap — built clean
```

Should unstick the queued ofborg-darwin checks.
