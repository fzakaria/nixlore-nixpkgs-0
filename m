From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: remove libgpod dependency/feature
Date: Sat, 19 Jul 2025 13:12:47 +0000
Message-ID: <426403.c3092345237@nixpkgs.nixlore.dev>
In-Reply-To: <426403@nixpkgs.nixlore.dev>
References: <426403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426403#issuecomment-3092345237
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing up the changes and my apologies for the drips and drabs of changes from this end, but while at it, please also:

1. move to `pkgs/by-name`
2. `rec` -> `finalAttrs`
3. when patching, `--replace` -> `--replace-fail`
