From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidenv: autoupdate fix and prevent caching on hydra
Date: Mon, 18 Aug 2025 06:12:42 +0000
Message-ID: <434651.c3195262059@nixpkgs.nixlore.dev>
In-Reply-To: <434651@nixpkgs.nixlore.dev>
References: <434651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434651#issuecomment-3195262059
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix eval --json .#androidenv.androidPkgs.all.system-images.v35.google_apis.x86_64.meta.license
{"deprecated":false,"free":false,"fullName":"Unfree","redistributable":false,"shortName":"unfree"}
```
