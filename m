From: "richardfergie" <richardfergie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-probability: fix bazel build
Date: Wed, 05 Nov 2025 16:02:43 +0000
Message-ID: <458724.c3492055378@nixpkgs.nixlore.dev>
In-Reply-To: <458724@nixpkgs.nixlore.dev>
References: <458724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458724#issuecomment-3492055378
X-GitHub-Login: richardfergie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nix-formatting I'm getting a hash mismatch error when I try to run `nix-shell --run treefmt` and the other suggested commands.

```
       error: hash mismatch in file downloaded from 'https://biomejs.dev/schemas/2.1.2/schema.json':
         specified: sha256:07qlk53lja9rsa46b8nv3hqgdzc9mif5r1nwh7i8mrxcqmfp99s2
         got:       sha256:1d909q6abxc3kcaqx4b9ibkfgzpwds5l8cylans8gpz0kvl3b1lz
```

@jfly
