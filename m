From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: Add updateScript
Date: Sun, 03 May 2026 23:18:35 +0000
Message-ID: <516271.r4216970690@nixpkgs.nixlore.dev>
In-Reply-To: <516271@nixpkgs.nixlore.dev>
References: <516271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516271#pullrequestreview-4216970690
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me on `aarch64-darwin`:

```sh
nix-shell maintainers/scripts/update.nix --argstr package dosbox-x
```

Running that command on this PR currently produces the diff from #516201, as desired.

Reviewed-by: samestep <samestep@users.noreply.github.com>
