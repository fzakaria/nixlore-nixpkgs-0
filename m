From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 08:25:25 +0000
Message-ID: <440352.c3257507320@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3257507320
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
└───nixpkgs: github:NixOS/nixpkgs/c6a788f552b7b7af703b1a29802a7233c0067908?narHash=sha256-6n/n1GZQ/vi%2BLhFXMSyoseKdNfc2QQaSBXJdgamrbkE%3D (2025-09-03 14:58:13)
$ darwin-version --nixpkgs-revision
c6a788f552b7b7af703b1a29802a7233c0067908
$ nix build nixpkgs#clang
```
