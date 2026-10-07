From: "fabiob" <fabiob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-toolbox 3.8.1-88030: Download 404s for x86_64-linux
Date: Wed, 07 Oct 2026 20:43:45 +0000
Message-ID: <571434.c6046492464@nixpkgs.nixlore.dev>
In-Reply-To: <571434@nixpkgs.nixlore.dev>
References: <571434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571434#issuecomment-6046492464
X-GitHub-Login: fabiob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until someone approves, you can test with:

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:fabiob/nixpkgs/jetbrains-toolbox-non-cdn-links#jetbrains-toolbox
```
