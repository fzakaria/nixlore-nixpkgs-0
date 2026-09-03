From: "MoonsilverTV" <MoonsilverTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.23.1 -> 0.23.2
Date: Thu, 03 Sep 2026 21:06:20 +0000
Message-ID: <559512.c5532138092@nixpkgs.nixlore.dev>
In-Reply-To: <559512@nixpkgs.nixlore.dev>
References: <559512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559512#issuecomment-5532138092
X-GitHub-Login: MoonsilverTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 559512 --package python3Packages.tokenizers"`
```
--------- Report for 'x86_64-linux' ---------
1 package built:
python3Packages.tokenizers
```

Sadly I couldn't build the full dependency tree because my build freezes in `triton-llvm` in the check phase on `/build/source/llvm/build/bin/llvm-exegesis -mode latency -opcode-name=ADD64rr -x86-lbr-sample-period 123 -repetition-mode loop`
And I don't intend to get that to work during this PR

Diff looks good
Version is correct
Ignored tests are sensible
