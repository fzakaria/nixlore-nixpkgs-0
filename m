From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Mon, 23 Nov 2026 15:45:11 +0000
Message-ID: <573155.c7106053171@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-7106053171
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This failed to post, but there are some failures on darwin. It looks like these are all preexisting failures or new packages. I guess at some point we should mark them broken, but it doesn't have to be in this PR.

Aye, maybe you could do that in a follow-up so that you can also include the respective reasons :pray: 


> @DerGuteMoritz could you change the target branch to staging? The plan is to target staging for egg updates in the future as discussed here: [#587760 (comment)](https://github.com/NixOS/nixpkgs/pull/587760#issuecomment-6910339552).

Very well, done!


> We should keep it based on an old version of master (that's already been merged to staging), as it is now, so you don't need to rebase or push anything.

I just went and rebased it to the latest `master` commit in `staging` today for good measure. Also, I ran another egg index update and this unbroke two more eggs and added a few new ones, too. I updated the `nixpkgs-review` report in the PR description only this time.
