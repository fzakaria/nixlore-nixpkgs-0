From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fverb: mark broken on darwin-aarch64
Date: Wed, 12 Nov 2025 22:24:14 +0000
Message-ID: <460925.c3524160538@nixpkgs.nixlore.dev>
In-Reply-To: <460925@nixpkgs.nixlore.dev>
References: <460925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460925#issuecomment-3524160538
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one actually did build on darwin a while ago:  2025-03-22
https://hydra.nixos.org/build/310545103
So I'll keep the ``broken`` line and just add a comment that says:
```
clang++: error: unsupported option '-mfpu=' for target 'arm64-apple-darwin'
clang++: error: unsupported option '-mfloat-abi=' for target 'arm64-apple-darwin'
```

Is that OK?
