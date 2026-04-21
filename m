From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-rebuild-ng (darwin, sandbox issue)
Date: Tue, 21 Apr 2026 17:03:31 +0000
Message-ID: <511860.c4290394763@nixpkgs.nixlore.dev>
In-Reply-To: <511860@nixpkgs.nixlore.dev>
References: <511860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511860#issuecomment-4290394763
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anything maybe you are using an alternative implementation

No, also using regular nix, not overriding the package or doing anything interesting.

It looks like this is the current version in master...

```
$ nix eval github:nixos/nixpkgs#nix.version
"2.34.6+1"
$ nix eval github:nixos/nixpkgs/f61d57aa3f2f71308169bf4077e87ff6e77e9cfc#nix.version
"2.34.6+1"
```

I think the `+1` might just mean that it has these (default) patches: https://github.com/NixOS/nixpkgs/blob/f61d57aa3f2f71308169bf4077e87ff6e77e9cfc/pkgs/tools/package-management/nix/default.nix#L134
