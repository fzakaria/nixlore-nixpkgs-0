From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: use nix-update-script in packages using fetchFromRadicle
Date: Mon, 23 Nov 2026 10:09:38 +0000
Message-ID: <564685.c7097570751@nixpkgs.nixlore.dev>
In-Reply-To: <564685@nixpkgs.nixlore.dev>
References: <564685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564685#issuecomment-7097570751
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lorenzleutgeb I think the reason why the merge bot failed is because `radicle-tui` is marked as broken, so its maintainer list is not fetched, causing the bot to think there is no one who is a maintainer of all touched packages.

But assuming I didn't miss anything all packages affected by this PR should be maintained by `lib.teams.radicle`, so if the bot were able to see the maintainers of broken packages, you should have been able to merge this.
