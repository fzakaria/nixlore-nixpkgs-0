From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krep: 1.1.2 -> 1.5.0
Date: Tue, 10 Feb 2026 15:53:53 +0000
Message-ID: <479147.c3878808637@nixpkgs.nixlore.dev>
In-Reply-To: <479147@nixpkgs.nixlore.dev>
References: <479147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479147#issuecomment-3878808637
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix run nixpkgs#krep
Illegal instruction        (core dumped) nix run nixpkgs#krep
```

This update broke krep, and considering they added AVX-512 SIMD for all searching in 1.4.2 I thought this package should be purged or not updated?

Edit: Should I open a PR to remove it? @wegank 
Edit2: I thought AVX-512 SIMD wasn't allowed instructions, but the issue was actually in the Makefile according to @K900 (thanks)
Edit3: see https://github.com/NixOS/nixpkgs/pull/489138
