From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: 0.3.0 -> 0.4.0
Date: Mon, 04 May 2026 12:21:26 +0000
Message-ID: <516321.r4219968952@nixpkgs.nixlore.dev>
In-Reply-To: <516321@nixpkgs.nixlore.dev>
References: <516321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516321#pullrequestreview-4219968952
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516321`
Commit: `0067603565e666853986ede3305f72d358b8d145`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brush

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brush

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- brush

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- brush

---
```bash
nix-build --attr 'pkgs.pkgs.brush.passthru.tests'
```
### `x86_64-linux`
```
Checking:
brushinfo performs to inspect completions
expected /nix/store/mv4qbj0qv3b7ggdnds42h58kzcy35hfb-expected and actual /nix/store/kx7v3icxm0sgy1cxg1k0xs27ckp1rwdp-actual match.
OK
/nix/store/zmfhj7087n3i24fc5spxmp2vij0w3gmi-equal-contents-brushinfo-performs-to-inspect-completions
```
### `aarch64-linux`
```
Checking:
brushinfo performs to inspect completions
expected /nix/store/pw4ik4yz0m59k5906i9fkshlpw8xgzy8-expected and actual /nix/store/brk6cvkf17pgkicw0jqygfy629zq5f85-actual match.
OK
/nix/store/50di71cs3ca5viw8q75qj6vnpc9zmyri-equal-contents-brushinfo-performs-to-inspect-completions
```
### `x86_64-darwin`
```
Checking:
brushinfo performs to inspect completions
expected /nix/store/xflsqbasd620lsibi812h4awk956i5z6-expected and actual /nix/store/h8798szhy50l0s6yr2iybzc391lky3jj-actual match.
OK
/nix/store/idk024g8lqhbr3s5v4rkkzqv4lsdvvnq-equal-contents-brushinfo-performs-to-inspect-completions
```
### `aarch64-darwin`
```
Checking:
brushinfo performs to inspect completions
expected /nix/store/8ykc9m6fv5br6lvvri56vgalr1w03vyx-expected and actual /nix/store/d5kb035glal920dbky1b038bh97qbnaa-actual match.
OK
/nix/store/9gr5fg092w3kn714d7sqb84s2cy07ry5-equal-contents-brushinfo-performs-to-inspect-completions
```

Reviewed-by: kachick <kachick@users.noreply.github.com>
