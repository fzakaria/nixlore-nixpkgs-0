From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enca: 1.19 -> 1.22
Date: Wed, 27 May 2026 15:36:43 +0000
Message-ID: <524237.c4556079813@nixpkgs.nixlore.dev>
In-Reply-To: <524237@nixpkgs.nixlore.dev>
References: <524237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524237#issuecomment-4556079813
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524237`
Commit: [`dd053dc7d137c22ef83abb88205d91fb63c9b661`](https://github.com/NixOS/nixpkgs/commit/dd053dc7d137c22ef83abb88205d91fb63c9b661) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd053dc7d137c22ef83abb88205d91fb63c9b661..pull/524237/head))
Merge: [`3122e1d92bfc2d6eb6b9d4931e600d1cf62e57c1`](https://github.com/NixOS/nixpkgs/commit/3122e1d92bfc2d6eb6b9d4931e600d1cf62e57c1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26521193159

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bombono
- enca

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- bombono
- enca

---

enca
<pre>checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking dependency style of gcc... none
checking whether to enable maintainer-specific portions of Makefiles... no
checking for gawk... (cached) gawk
checking for gcc... (cached) gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether gcc accepts -g... (cached) yes
checking for gcc option to enable C11 features... (cached) none needed
checking whether gcc understands -c and -o together... (cached) yes
checking for aarch64-unknown-linux-gnu-gcc... aarch64-unknown-linux-gnu-gcc
checking whether the compiler supports GNU C... (cached) yes
checking whether aarch64-unknown-linux-gnu-gcc accepts -g... yes
checking for aarch64-unknown-linux-gnu-gcc option to enable C11 features... (cached) none needed
checking whether aarch64-unknown-linux-gnu-gcc understands -c and -o together... yes
checking whether the C compiler works... no
configure: error: in &#x27;/build/source&#x27;:
configure: error: C compiler cannot create executables
See &#x27;config.log&#x27; for more details</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- enca
