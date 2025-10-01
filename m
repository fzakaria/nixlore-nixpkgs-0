From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Wed, 01 Oct 2025 12:38:06 +0000
Message-ID: <447604.c3356112746@nixpkgs.nixlore.dev>
In-Reply-To: <447604@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#issuecomment-3356112746
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a buildPhase error:

```
$ nix shell github:RobertCraigie/nixpkgs/feat/glide-browser#glide-browser
...
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }

> glide@1.0.0 bootstrap /build/source
> bash ./scripts/bootstrap.sh --offline

++ dirname ./scripts/bootstrap.sh
+ cd ./scripts/..
+ [[ !  --offline  =~  --offline  ]]
+ ./scripts/bundle.sh
./scripts/bootstrap.sh: ./scripts/bundle.sh: /usr/bin/env: bad interpreter: No such file or directory
 ELIFECYCLE  Command failed with exit code 126.
 ```
