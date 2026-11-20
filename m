From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-actions-lock: 0.4.1 -> 0.5.1
Date: Fri, 20 Nov 2026 01:36:09 +0000
Message-ID: <590649.r5986220290@nixpkgs.nixlore.dev>
In-Reply-To: <590649@nixpkgs.nixlore.dev>
References: <590649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590649#pullrequestreview-5986220290
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Compared to upstream asset https://github.com/github/gh-actions-lock/releases/download/v0.5.1/linux-amd64

```console
> git checkout 2dad1da
> /tmp/cdtemp.HH1cbt/linux-amd64 --no-fix --json 2>/dev/null | sha256sum
8c9fa7fb8c877c7c457a75d7192fcdac2d04fad31701d01d54a095ad5554f3fb  -

> /nix/store/zjj976sm50c274grq2x7wrgj3nlcm3dp-gh-actions-lock-0.5.1/bin/gh-actions-lock --no-fix --json 2>/dev/null | sha256sum
8c9fa7fb8c877c7c457a75d7192fcdac2d04fad31701d01d54a095ad5554f3fb  -

> tree /nix/store/zjj976sm50c274grq2x7wrgj3nlcm3dp-gh-actions-lock-0.5.1/
/nix/store/zjj976sm50c274grq2x7wrgj3nlcm3dp-gh-actions-lock-0.5.1/
└── bin
    └── gh-actions-lock

2 directories, 1 file
```

LGTM 👍

Reviewed-by: kachick <kachick@users.noreply.github.com>
