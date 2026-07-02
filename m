From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpclient: keep nixpkgs-update opt-out visible
Date: Thu, 02 Jul 2026 23:33:36 +0000
Message-ID: <537978.c4871303498@nixpkgs.nixlore.dev>
In-Reply-To: <537978@nixpkgs.nixlore.dev>
References: <537978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537978#issuecomment-4871303498
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without:

```
$ nix eval --impure --raw --expr 'with import ./. {}; gpclient.meta.position'
/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/gp/gpauth/package.nix:44
```

With:

```
$ nix eval --impure --raw --expr 'with import ./. {}; gpclient.meta.position'
/Users/ihrachyshka/src/nixpkgs/pkgs/by-name/gp/gpclient/package.nix:50              
```
