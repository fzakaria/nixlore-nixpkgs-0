From: "George-Miao" <George-Miao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscoq -> 2.3.0 & add vsrocq extension
Date: Sun, 16 Nov 2025 16:28:37 +0000
Message-ID: <460186.c3538923374@nixpkgs.nixlore.dev>
In-Reply-To: <460186@nixpkgs.nixlore.dev>
References: <460186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460186#issuecomment-3538923374
X-GitHub-Login: George-Miao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output of v2.3.3 doesn't seem to contain anything useful:

```
❯ tree /nix/store/bb3j1g37gw2438m4h275d3qmm7admw4r-ocaml4.14.2-vscoq-language-server-2.3.3/
bb3j1g37gw2438m4h275d3qmm7admw4r-ocaml4.14.2-vscoq-language-server-2.3.3
├── share
│   └── doc
│       └── vscoq-language-server
│           └── README.md
└── lib
    └── ocaml
        └── 4.14.2
            └── site-lib
                └── vscoq-language-server
                    ├── opam
                    ├── META
                    └── dune-package
```

I don't know if this is related to the `vscoq-language-server` being actually a meta package for compatibility on dune.
