From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.eamodio.gitlens: fix build
Date: Wed, 19 Nov 2025 03:47:13 +0000
Message-ID: <462933.c3550579627@nixpkgs.nixlore.dev>
In-Reply-To: <462933@nixpkgs.nixlore.dev>
References: <462933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462933#issuecomment-3550579627
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on x86_64-linux:

```
$ nix build github:NixOS/nixpkgs/28e859cf32aff1abe82537841c163034ab0fc84c#vscode-extensions.eamodio.gitlens --print-out-paths
/nix/store/2qc3vf42077jhsak1lamj48km7kh9iik-vscode-extension-gitlens-17.7.1
```

I tried the nix-shell command and it worked too. Sounds like the original reporter of the build failure is also reporting the issue though, so maybe it's Mac or ARM specific? https://github.com/NixOS/nixpkgs/issues/462082#issuecomment-3550028662

@matteo-pacini you put that this built on x86_64-darwin and aarch64-darwin for you in the PR description, could you double check it builds for you on both of those systems?
