From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pywal16: 3.8.14 -> 3.8.15
Date: Wed, 15 Apr 2026 20:58:32 +0000
Message-ID: <510166.c4255426715@nixpkgs.nixlore.dev>
In-Reply-To: <510166@nixpkgs.nixlore.dev>
References: <510166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510166#issuecomment-4255426715
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, sorry, I thought they are the same. And yes we should only keep one of them, make the top level one a simple wapper of the library, as in beets:
```
❯ cat pkgs/by-name/be/beets/package.nix
{
  python3,
}:

python3.pkgs.toPythonApplication python3.pkgs.beets
```
