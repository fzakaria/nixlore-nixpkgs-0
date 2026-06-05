From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: unbreak on darwin
Date: Fri, 05 Jun 2026 03:46:53 +0000
Message-ID: <527306.c4627909318@nixpkgs.nixlore.dev>
In-Reply-To: <527306@nixpkgs.nixlore.dev>
References: <527306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527306#issuecomment-4627909318
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A playerctl` on x86_64-darwin (Intel Mac, macOS 15.6.1 Sequoia, nixpkgs master + this PR):

```
:white_check_mark: playerctl — built clean
```

Should unstick the queued ofborg-darwin checks.
