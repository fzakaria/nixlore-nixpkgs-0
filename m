From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Sun, 11 Jan 2026 16:17:40 +0000
Message-ID: <446307.c3734925593@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3734925593
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to have gotify notifications.

Any idea how to integrate the package provided in https://github.com/NixOS/nixpkgs/pull/445639 into this module, as suggested by the author ? Unfortunately that PR is 4 months old and was never merged and followed upon.

Simply adding the package to the environment still results in the same error as when it's absent:

```
 sudo cscli notifications test http_default
Error: cscli notifications test: loading plugin: binary for plugin http_default not found
```

Edit: i haven't noticed that package comes from the main crowdsec repo. So I guess that PR should be closed and this PR could integrate building the plugin.

Edit2: I got it working. I'll [submit a PR](https://github.com/TornaxO7/nixpkgs/pull/2) to you
