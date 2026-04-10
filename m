From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_4: 3.4.8 -> 3.4.9
Date: Fri, 10 Apr 2026 06:23:55 +0000
Message-ID: <499156.c4221517043@nixpkgs.nixlore.dev>
In-Reply-To: <499156@nixpkgs.nixlore.dev>
References: <499156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499156#issuecomment-4221517043
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR didn't trigger the issue, but perhaps you're interested?  `ruby` [fails on darwin](https://hydra.nixos.org/build/326288160) now, failing the `installCheckPhase` written in the expression:
```
CC='clang -std=gnu23' should be 'clang' by default
```

Cross-link: PR #507470
