From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scraper: 0.25.0 -> 0.26.0
Date: Sun, 22 Mar 2026 16:28:54 +0000
Message-ID: <502107.r3988298606@nixpkgs.nixlore.dev>
In-Reply-To: <502107@nixpkgs.nixlore.dev>
References: <502107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502107#pullrequestreview-3988298606
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
> tree /nix/store/m91fk8c9k857d73m5xfgs1gw608mlp4r-scraper-0.26.0
/nix/store/m91fk8c9k857d73m5xfgs1gw608mlp4r-scraper-0.26.0
├── bin
│   └── scraper
└── share
    └── man
        └── man1
            └── scraper.1.gz

5 directories, 2 files

> curl -s https://learn.microsoft.com/en-gb/typography/opentype/spec/scripttags | /nix/store/m91fk8c9k857d73m5xfgs1gw608mlp4r-scraper-0.26.0/bin/scraper 'tbody tr td:nth-child(2)' | tail
<td>'toto'</td>
<td>'tutg'</td>
<td>'ugar'</td>
<td>'vai '</td>
<td>'vith'</td>
<td>'wcho'</td>
<td>'wara'</td>
<td>'yezi'</td>
<td>'yi&nbsp;&nbsp;'</td>
<td>'zanb'</td>
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502107`
Commit: `2300053f0a62fd2a51fb1cf62902bb73d31a5eeb`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scraper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scraper

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- scraper

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- scraper

Reviewed-by: kachick <kachick@users.noreply.github.com>
