From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cargo c setup hook
Date: Wed, 21 Jan 2026 14:48:10 +0000
Message-ID: <482280.c3778525305@nixpkgs.nixlore.dev>
In-Reply-To: <482280@nixpkgs.nixlore.dev>
References: <482280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482280#issuecomment-3778525305
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if I should replace

```nix
dontCargoBuild = true;
dontCargoCheck = true;
dontCargoInstall = true;
```

with custom

```
buildCAPI = true;
```

Maybe also rename `cargoc*Hook` to `cargoC*Hook`.
