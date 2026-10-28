From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.14.1 -> 0.14.2
Date: Wed, 28 Oct 2026 08:55:02 +0000
Message-ID: <579246.c6464769158@nixpkgs.nixlore.dev>
In-Reply-To: <579246@nixpkgs.nixlore.dev>
References: <579246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579246#issuecomment-6464769158
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A simple and effective workflow I'd recommend is:
> 
> * Wait until a new release is available.
> * Try to update the package locally using `nix-shell maintainers/scripts/update.nix --argstr package spotifast` (this is roughly the same script the update bot uses).
> * Test it. If the script updates the package successfully and everything works as expected, you just need to wait for the bot to open a PR and ping you for review, then you can just merge it yourself.
> 
> If additional code changes are needed, a manual PR is required (though keep in mind this can take much longer to get merged).
> 
> Since you use Claude, you can feed this workflow into it. You can also point it to https://nixkeeper.com/llms.txt to ask questions about the packages you maintain, like when the bot will retry an update, if a build is failing, etc.
> 
> I unfortunately cannot help you merge this PR, but I will run nixpkgs-review-gha and leave a review later if everything looks right and I have time to do some testing. :) Just be aware this PR will block the bot on Oct 29 if not merged by then.

Thank you for the detailed information. Going forward, I will follow your recommendations on how to handle app updates and when to create a PR.
