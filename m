From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.11 -> 0.12.2
Date: Sun, 27 Sep 2026 14:22:33 +0000
Message-ID: <545221.r5330634006@nixpkgs.nixlore.dev>
In-Reply-To: <545221@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221#pullrequestreview-5330634006
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bin/mmio.py` file does not appear to be executable now (it was before this PR), and there is a new `bin/throttled_version.py` that is also not executable.
However, neither of these files appear to be runnable scripts, so they should be moved out of the bin directory imo. I am not familiar with the package, so could you check?

Other than that and the nitpick I left, LGTM.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545221`
Commit: `177bc9ae6f1e83dedc86c1a80d3a9f1a7360b5f2`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- throttled
