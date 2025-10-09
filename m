From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Thu, 09 Oct 2025 19:53:23 +0000
Message-ID: <449896.c3387293668@nixpkgs.nixlore.dev>
In-Reply-To: <449896@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#issuecomment-3387293668
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @osbm eval is failing, also needs treefmt

I also want the evaluation to pass. 

I thought that if the second commit was comprised of entirely of renames, without touching any of the contents, it would be easier to review. But i think touching badly formatted nix files might have caused nixfmt errors in this PR.

About eval:

The result package is missing because the word result is in the gitignore :)

Also there are couple more packages needs to be excluded from migration in order to fix CI. (Because they have hardcoded paths in all-packages.nix and python-packages.nix files. I made a list of them but cant verify cause i am away from the PC.

I was a little busy today i am sorry. I will rebase to the  latest commit then fix the issues, then hopefully we can get a clean CI result to confirm this works without any issues.

I love yall, thanks for all your contributions. 🙏❤️
