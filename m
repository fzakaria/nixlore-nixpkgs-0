From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linear-cli: init at 1.9.1
Date: Sat, 07 Feb 2026 23:04:22 +0000
Message-ID: <488115.c3865714270@nixpkgs.nixlore.dev>
In-Reply-To: <488115@nixpkgs.nixlore.dev>
References: <488115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488115#issuecomment-3865714270
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488115`
Commit: [`8b18bb243e03e2dd66a53d77d05e951244dab012`](https://github.com/NixOS/nixpkgs/commit/8b18bb243e03e2dd66a53d77d05e951244dab012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b18bb243e03e2dd66a53d77d05e951244dab012..pull/488115/head))
Merge: [`f01b9ee1639fdda6aa3b79b7df89f3c82ca5c82b`](https://github.com/NixOS/nixpkgs/commit/f01b9ee1639fdda6aa3b79b7df89f3c82ca5c82b)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/21788305687

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linear-cli

---

Error logs: `x86_64-linux`

linear-cli
<pre>bwrap: setting up uid map: Permission denied
bwrap: setting up uid map: Permission denied
bwrap: setting up uid map: Permission denied
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/xzf92zh59k0q9n1yi1wb0i3k11yaldk7-linear-cli-1.9.1/share/bash-completion/completions/linear.bash&#x27; does not exist or has zero size</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linear-cli

---

Error logs: `aarch64-linux`

linear-cli
<pre>bwrap: setting up uid map: Permission denied
bwrap: bwrap: setting up uid map: Permission denied
setting up uid map: Permission denied
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/w03pdfczgg6lpzprhrmnm8555j6rlh0b-linear-cli-1.9.1/share/bash-completion/completions/linear.bash&#x27; does not exist or has zero size</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- linear-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- linear-cli
