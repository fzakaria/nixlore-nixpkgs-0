From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: 3.1.14 -> 3.1.15
Date: Sat, 30 May 2026 10:04:27 +0000
Message-ID: <525850.r4395134265@nixpkgs.nixlore.dev>
In-Reply-To: <525850@nixpkgs.nixlore.dev>
References: <525850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525850#pullrequestreview-4395134265
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Similar to https://github.com/NixOS/nixpkgs/pull/492047#pullrequestreview-3831869252, I tested this with:

```console
nix build \
  github:NixOS/nixpkgs?ref=pull/525850/merge#antora{,-{ui-default,lunr-extension}}
```

Reviewed-by: trueNAHO <trueNAHO@users.noreply.github.com>
