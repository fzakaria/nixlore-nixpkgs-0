From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 17:25:45 +0000
Message-ID: <452990.c3416450222@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#issuecomment-3416450222
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
       >        error: undefined variable 'random-user-agent'
       >        at /nix/store/x1qydz4a5z991wj1lkg707yb6sfsqh1a-source/pkgs/by-name/co/conkeyscan/package.nix:50:5:
       >            49|     pysocks
       >            50|     random-user-agent
       >              |     ^
       >            51|     readchar
```

You also need to remove `random-user-agent` at line 50 of `conkeyscan`.
