From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop: Broken authentication since 3.5.xx
Date: Wed, 27 May 2026 12:29:54 +0000
Message-ID: <524797.c4554501971@nixpkgs.nixlore.dev>
In-Reply-To: <524797@nixpkgs.nixlore.dev>
References: <524797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524797#issuecomment-4554501971
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build of `github-desktop` seems to work for me:

```bash
nix build github:dtomvan/nixpkgs/3df6711ec6354fe09453e0f1e79d3480ec606eb4#github-desktop
# or without flakes
nix-build -A github-desktop https://github.com/dtomvan/nixpkgs/archive/3df6711ec6354fe09453e0f1e79d3480ec606eb4.tar.gz
```

Could you test it?
