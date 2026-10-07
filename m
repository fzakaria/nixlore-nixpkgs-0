From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direnv: 2.37.1 -> 2.38.1
Date: Wed, 07 Oct 2026 11:49:36 +0000
Message-ID: <571156.r5441818465@nixpkgs.nixlore.dev>
In-Reply-To: <571156@nixpkgs.nixlore.dev>
References: <571156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571156#pullrequestreview-5441818465
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux (NixOS unstable), applied on top of current master.

- Builds fine.
- In an isolated project, side by side with 2.37.1: an unapproved `.envrc` is blocked, `allow` works, `exec` and `export json` load exported variables, `PATH_add`, `dotenv_if_exists` and `source_env_if_exists`, and it also loads from a subdirectory. `hook bash|zsh|fish` and `stdlib` print fine.

Disclosure: the tests were scripted and run with Claude Code (claude-opus-5-5), which also drafted this comment; I reviewed the results.

Reviewed-by: jontxux <jontxux@users.noreply.github.com>
