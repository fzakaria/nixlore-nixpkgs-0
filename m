From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: init at 0.34.0
Date: Wed, 17 Jun 2026 17:24:08 +0000
Message-ID: <524195.r4517975882@nixpkgs.nixlore.dev>
In-Reply-To: <524195@nixpkgs.nixlore.dev>
References: <524195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524195#pullrequestreview-4517975882
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tested this on aarch64-darwin, here are some fixes. MacOS release comes packaged with everything ready to use, so we don't need to do anything beyond installing completions.

macos release format:
```
├── bin/
│   └── sbx*
├── completions/
│   ├── bash/
│   │   └── sbx
│   ├── fish/
│   │   └── sbx.fish
│   └── zsh/
│       └── _sbx
├── libexec/
│   ├── containerd-shim-nerdbox-v1*
│   ├── lib/
│   │   └── libsailor.dylib*
│   ├── mkfs.erofs*
│   ├── mkfs.ext4*
│   ├── nerdbox-initrd-arm64*
│   └── nerdbox-kernel-arm64*
├── LICENSE
└── THIRD-PARTY-NOTICES
```
