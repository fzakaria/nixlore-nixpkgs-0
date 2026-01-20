From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 02:40:55 +0000
Message-ID: <479581.c3770769028@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3770769028
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually use only `x86_64-linux` and `x86_64-darwin`. I added `aarch64-darwin` to a branch for now.
Can you try again with this command?

```bash
nix shell 'github:kachick/dotfiles/43256914ba0c2fe4af38d35edbc572c3df97e484#lima-full'
```

It takes a few minutes to build the `lima-full` package. On the macos-26 GHA runner, it took 12 minutes.
