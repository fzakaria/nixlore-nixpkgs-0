From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: resolve missing i18n on Darwin
Date: Sun, 27 Sep 2026 05:42:50 +0000
Message-ID: <560503.c5853083983@nixpkgs.nixlore.dev>
In-Reply-To: <560503@nixpkgs.nixlore.dev>
References: <560503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560503#issuecomment-5853083983
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560503 --package git`
Commit: `5eb15cd98642d9da404a3fc318696f95c6e700aa`

---
### `aarch64-darwin`

  ✅ 1 package built:

- git

---

  Installed locales:
```console
$ tree ./results/git-aarch64-darwin/share/locale
./results/git-aarch64-darwin/share/locale
├── bg
│   └── LC_MESSAGES
│       └── git.mo
├── ca
│   └── LC_MESSAGES
│       └── git.mo
├── de
│   └── LC_MESSAGES
│       └── git.mo
├── el
│   └── LC_MESSAGES
│       └── git.mo
├── es
│   └── LC_MESSAGES
│       └── git.mo
├── fr
│   └── LC_MESSAGES
│       └── git.mo
├── ga
│   └── LC_MESSAGES
│       └── git.mo
├── id
│   └── LC_MESSAGES
│       └── git.mo
├── is
│   └── LC_MESSAGES
│       └── git.mo
├── it
│   └── LC_MESSAGES
│       └── git.mo
├── ko
│   └── LC_MESSAGES
│       └── git.mo
├── pl
│   └── LC_MESSAGES
│       └── git.mo
├── pt_PT
│   └── LC_MESSAGES
│       └── git.mo
├── ru
│   └── LC_MESSAGES
│       └── git.mo
├── sv
│   └── LC_MESSAGES
│       └── git.mo
├── tr
│   └── LC_MESSAGES
│       └── git.mo
├── uk
│   └── LC_MESSAGES
│       └── git.mo
├── vi
│   └── LC_MESSAGES
│       └── git.mo
├── zh_CN
│   └── LC_MESSAGES
│       └── git.mo
└── zh_TW
    └── LC_MESSAGES
        └── git.mo

41 directories, 20 files
```
