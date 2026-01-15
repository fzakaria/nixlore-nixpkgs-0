From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Thu, 15 Jan 2026 15:43:15 +0000
Message-ID: <447403.r3666264126@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#pullrequestreview-3666264126
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I skimmed the diff _very_ quickly again. No obvious issues.

Rebuild count isn't particularly relevant to NixOS modules, but only seeing two is still encouraging:

- [nixos-install-tools](https://search.nixos.org/packages?channel=unstable&show=nixos-install-tools&from=0&size=50&sort=relevance&type=packages&query=nixos-install-tools)
- [tests.nixos-functions.nixos-test](https://search.nixos.org/packages?channel=unstable&show=tests.nixos-functions.nixos-test&from=0&size=50&sort=relevance&type=packages&query=tests.nixos-functions.nixos-test)

I'll [run](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/21037047475) a nixpkgs-review just to be safe (not sure if nixpkgs-review-gha will be able to build `tests.nixos-functions.nixos-test`, but we'll see). EDIT: ah, it's blacklisted.

I aim to get this merged promptly before the inevitable conflicts reappear. If issues are found post-merge we can fix or revert as necessary.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
