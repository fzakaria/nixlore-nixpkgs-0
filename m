From: "lukas-sgx" <lukas-sgx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rux: init at 0.3.0
Date: Sun, 05 Jul 2026 17:32:26 +0000
Message-ID: <538690.c4886980596@nixpkgs.nixlore.dev>
In-Reply-To: <538690@nixpkgs.nixlore.dev>
References: <538690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538690#issuecomment-4886980596
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have updated the PR. Tell me, is everything correct?

No you must do
 ```sh
git rebase -i HEAD~2
# the number depend of how many commit you want rebase from the head of the ref
```

nano editor open and into you must modify the first word of the line with the commit `rux: cleanup: remove old directory and revert all-packages.nix` the default first word is `pick` replace it by `f` save the file and do `git push --force-with-lease`

The only commit at the end is [rux: init at 0.3.0](https://github.com/NixOS/nixpkgs/pull/538690/commits/55266765d79eabd2d34e768db69bc357dd99af4d)
