From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minhtml: 0.16.4 -> 0.18.1
Date: Thu, 30 Oct 2025 12:16:43 +0000
Message-ID: <456236.r3399320583@nixpkgs.nixlore.dev>
In-Reply-To: <456236@nixpkgs.nixlore.dev>
References: <456236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456236#pullrequestreview-3399320583
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍
```console
> ./minhtml-x86_64-linux/bin/minhtml --help | head
minhtml 0.18.1
Extremely fast and smart HTML + JS + CSS minifier

USAGE:
    minhtml [FLAGS] [OPTIONS] [inputs]...

FLAGS:
        --allow-noncompliant-unquoted-attribute-values
            Allow unquoted attribute values in the output to contain characters prohibited by the [WHATWG
            specification](https://html.spec.whatwg.org/multipage/syntax.html#attributes-2). These will still be parsed
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456236`
Commit: `5516393ce39a2ba847def97dc7bf23dcb27cf014`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minhtml

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- minhtml

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- minhtml

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- minhtml

Reviewed-by: kachick <kachick@users.noreply.github.com>
