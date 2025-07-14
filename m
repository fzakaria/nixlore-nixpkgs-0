From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.monad-bayes: disable tests on not x86_64-linux
Date: Mon, 14 Jul 2025 13:23:28 +0000
Message-ID: <425056.c3069606928@nixpkgs.nixlore.dev>
In-Reply-To: <425056@nixpkgs.nixlore.dev>
References: <425056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425056#issuecomment-3069606928
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks absolutely reasonable.

> do you know if the x86_64-darwin machines in your CI are native or emulated via Rosetta?

I don't know, but already because I don't know what's meant by "your CI". I guess you mean the CI in the github repo tweag/monad-bayes, but I'm not a Tweag employee or affiliate (anymore) and can't configure the github repo. From the .github folder I'm guessing that it's the standard free github runners, whatever that means in this case.
