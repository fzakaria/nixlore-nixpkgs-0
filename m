From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtbase - materialgram & telegram-desktop & more packages on darwin
Date: Fri, 24 Oct 2025 00:23:21 +0000
Message-ID: <455059.c3440045809@nixpkgs.nixlore.dev>
In-Reply-To: <455059@nixpkgs.nixlore.dev>
References: <455059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455059#issuecomment-3440045809
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wayland is introduced by qtbase.
Note for maintainers (qtbase):
@NickCao @LunNova
```

         nix log /nix/store/58bfa8b8fs6qwrs2qqwhd4kh7c9zwxzc-wayland-1.24.0.drv
error: Cannot build '/nix/store/iyql8psz0p6f6rvs1icpf26467l0jdfn-qtbase-6.10.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5d6isdq2609gj01flm0y8zsdkrb1448a-qtbase-6.10.0
         /nix/store/83jq4xnghz8vjgncwa88ndgy2qy6phmf-qtbase-6.10.0-dev
```
