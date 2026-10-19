From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-bilibili-stream: init at 2.1.5
Date: Mon, 19 Oct 2026 01:40:30 +0000
Message-ID: <574725.c6257837092@nixpkgs.nixlore.dev>
In-Reply-To: <574725@nixpkgs.nixlore.dev>
References: <574725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574725#issuecomment-6257837092
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the suggestion from the community, I've squashed the two follow-up commits into the original `init` commit. The PR now has two commits:

- `123abd0` — maintainers: add kitsunori
- `7941e7a` — obs-bilibili-stream: init at 2.1.5

The rewrite does not change the content: the tree is identical, the derivation produces the same output path, and the produced files are byte-for-byte the same (`.so`, `config.json`, `en-US.ini`). The PR title and description are unchanged.

CI has re-run on the new head and passes as before: 22 checks pass, 2 skipped, and `Eval / compare` still reports `causes 1 rebuilds`.

*(This comment was drafted with AI assistance and reviewed by me.)*
