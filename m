From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcpuid: add dev output
Date: Mon, 26 Jan 2026 11:37:51 +0000
Message-ID: <482246.c3799133776@nixpkgs.nixlore.dev>
In-Reply-To: <482246@nixpkgs.nixlore.dev>
References: <482246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482246#issuecomment-3799133776
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the build of direct dependencies (found with `git grep libcpuid`) with:

```sh
nix build -Lf. lix nix smooth cpu-x
```

And they all succeeded, so I'm merging.
