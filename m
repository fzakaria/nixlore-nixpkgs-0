From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc: 15 -> 16
Date: Thu, 27 Aug 2026 16:50:35 +0000
Message-ID: <537781.c5442370258@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781#issuecomment-5442370258
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry! I thought I already responded!

Don't let me block you --- please! :)

you can just do

```nix
# TODO use `${toString default-gcc-version}` again
gccNGPackages = gccNGPackagesSet."15"; 
```

again. And fixing the TODO will be for me to do :)
