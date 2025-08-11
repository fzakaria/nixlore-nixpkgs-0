From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx-lint: init at 1.0.0
Date: Mon, 11 Aug 2025 21:36:16 +0000
Message-ID: <432870.r3107864050@nixpkgs.nixlore.dev>
In-Reply-To: <432870@nixpkgs.nixlore.dev>
References: <432870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432870#pullrequestreview-3107864050
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
./results/sphinx-lint-x86_64-linux/bin/sphinx-lint ~/repos/zappy/docs/
No problems found.
```
Cant believe my sphinx docs has no issues :eyes: 

```
[nix-shell:~/.cache/nixpkgs-review/pr-432870]$ ./results/sphinx-lint-x86_64-linux/bin/sphinx-lint ~/repos/pincer/
/home/sigmanificient/repos/pincer/docs/api/objects/index.rst:14: No newline at end of file. (missing-final-newline)
/home/sigmanificient/repos/pincer/docs/quickstart.rst:14: OMG TABS!!!1 (horizontal-tab)
/home/sigmanificient/repos/pincer/docs/quickstart.rst:15: OMG TABS!!!1 (horizontal-tab)
/home/sigmanificient/repos/pincer/docs/quickstart.rst:17: OMG TABS!!!1 (horizontal-tab)
/home/sigmanificient/repos/pincer/docs/api/index.rst:15: No newline at end of file. (missing-final-newline)
/home/sigmanificient/repos/pincer/docs/installing.rst:6: trailing whitespace (trailing-whitespace)
/home/sigmanificient/repos/pincer/docs/installing.rst:37: trailing whitespace (trailing-whitespace)
/home/sigmanificient/repos/pincer/docs/installing.rst:66: trailing whitespace (trailing-whitespace)
/home/sigmanificient/repos/pincer/docs/installing.rst:73: trailing whitespace (trailing-whitespace)
/home/sigmanificient/repos/pincer/docs/api/pincer.rst:170: No newline at end of file. (missing-final-newline)
/home/sigmanificient/repos/pincer/docs/interactions.rst:430: trailing whitespace (trailing-whitespace)
```
Well :sweat_smile:

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
