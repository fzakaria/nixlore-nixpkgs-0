From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scenefx: add default version alias that was forgot in #539969
Date: Wed, 12 Aug 2026 11:15:14 +0000
Message-ID: <551672.c5265947653@nixpkgs.nixlore.dev>
In-Reply-To: <551672@nixpkgs.nixlore.dev>
References: <551672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551672#issuecomment-5265947653
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-build . -A scenefx
error: attribute 'scenefx' in selection path 'scenefx' not found
```

The alias is missing in all-packages.nix
