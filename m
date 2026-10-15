From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: 0.7.5 -> 1.0.4
Date: Thu, 15 Oct 2026 00:28:32 +0000
Message-ID: <572351.c6181530937@nixpkgs.nixlore.dev>
In-Reply-To: <572351@nixpkgs.nixlore.dev>
References: <572351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572351#issuecomment-6181530937
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ci is failing because you made the file executable
if you click on the failing check you'll see the log says

> - pkgs/by-name/br/browsers/package.nix: Nix files must not be executable unless they have a shebang (`#!`) line. (https://github.com/NixOS/nixpkgs-vet/wiki/NPV-145)
> This PR introduces the problems listed above. Please fix them before merging, otherwise the base branch would break.

`git show HEAD` also tells me
```diff
commit 6f138c4ce59b59ab2603a56edd4441d6c459a4fa (HEAD)
Author: user <example@email.com>
Date:   2026-10-10T14:02:01 GMT

    browsers: 0.7.5 -> 0.8.0

diff --git a/pkgs/by-name/br/browsers/package.nix b/pkgs/by-name/br/browsers/package.nix
old mode 100644
new mode 100755
...
```
please set the name and e-mail in your git config properly aswell
