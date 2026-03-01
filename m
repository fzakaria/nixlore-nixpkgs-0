From: "KristijanZic" <KristijanZic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pana: init at 0.23.10
Date: Sun, 01 Mar 2026 05:45:36 +0000
Message-ID: <491086.c3979196905@nixpkgs.nixlore.dev>
In-Reply-To: <491086@nixpkgs.nixlore.dev>
References: <491086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491086#issuecomment-3979196905
X-GitHub-Login: KristijanZic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Thank you for taking a look at and testing my PR. I've done some more improvements in the update script with regards to all the previous feedback and I've updated the pubspec.lock.json. Both update and tests are passing.

> Not a huge fan of how the `postInstall` or test script are written, but also this is not for me to maintain.

With regards to this, I'd need some more actionable feedback on how to actually improve it and I'd really encourage you to show me how because I have other similar PRs so if this is one not good, other ones won't be as well.

Never the less, I'm personally happy with this and I'd get this merged.

That said I am 100% wiling to work on any improvements you might suggest to `postInstall` and test script  in a second PR. Or I can work on it now, I leave it up to you to decide :)
