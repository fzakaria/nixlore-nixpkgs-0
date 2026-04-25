From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ewm: init at 0-unstable-2026-03-01
Date: Sat, 25 Apr 2026 14:19:38 +0000
Message-ID: <495639.r4175674827@nixpkgs.nixlore.dev>
In-Reply-To: <495639@nixpkgs.nixlore.dev>
References: <495639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495639#pullrequestreview-4175674827
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmm, I am a bit confused how you make sure of this package since the build result is incomplete (missing elisp files):

```shellSession
$ tree result
result
└── lib
    └── libewm_core.so
```

I think packaging it as a [manual elisp package][1] should fix this.  [lspce][2] is an example.

[1]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/emacs/elisp-packages/manual-packages
[2]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce
