From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-away: fix updateScript
Date: Sat, 08 Nov 2025 04:30:26 +0000
Message-ID: <459654.r3437455840@nixpkgs.nixlore.dev>
In-Reply-To: <459654@nixpkgs.nixlore.dev>
References: <459654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459654#pullrequestreview-3437455840
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍 

```console
> gh pr checkout 459654 --repo 'NixOS/nixpkgs'
> nix-shell --pure maintainers/scripts/update.nix --argstr package go-away
this derivation will be built:
  /nix/store/fsmy3p2a0aiapscai6q3pifwql4xl64r-packages.json.drv
building '/nix/store/fsmy3p2a0aiapscai6q3pifwql4xl64r-packages.json.drv'...

Going to be running update for following packages:
 - go-away-0.7.0

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - go-away-0.7.0: UPDATING ...
 - go-away-0.7.0: DONE.

Packages updated!
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
