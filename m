From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix static builds
Date: Tue, 20 Oct 2026 15:51:49 +0000
Message-ID: <576043.c6295037287@nixpkgs.nixlore.dev>
In-Reply-To: <576043@nixpkgs.nixlore.dev>
References: <576043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576043#issuecomment-6295037287
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide a little more context about the end goal here? Like beyond making a static build not fail, why do you want a static build in the first place, what kind of function will the resulting machine perform, do you actually need TPM stuff to work, or are you just trying to get a dependent library/app to build?

I don't think this will break dynamically linked builds, but it might also really balloon binary sizes if there's a narrow application in mind.
