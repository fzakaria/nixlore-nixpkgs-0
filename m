From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Tue, 13 Oct 2026 11:01:00 +0000
Message-ID: <573155.c6144077482@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6144077482
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is great. I wanted to do this for a long time. Thank you. 

Gladly!

> If we could find another way around that `installationHelper` though that would be great.

Just had a shower thought which I think makes for a nicer appraoch. See the second commit I just pushed. Also note that we now no longer use `chicken-install` to run the tests since it's not possible to do that without also building the egg again. Instead, we now basically do it [how salmonella does it, too](https://github.com/mario-goulart/salmonella/blob/5458ae7cbe7840c41ca283462e19fd1f300cfb49/salmonella.scm#L639-L654). WDYT?

`nixpkgs-review` is still running, will update the report as soon as it has finished.
