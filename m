From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.19.5b
Date: Sun, 14 Jun 2026 17:41:14 +0000
Message-ID: <530731.r4493314413@nixpkgs.nixlore.dev>
In-Reply-To: <530731@nixpkgs.nixlore.dev>
References: <530731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530731#pullrequestreview-4493314413
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nixpkgs policy around browsers is pretty strict as they are very security sensitive. 

1. Does upstream keep up with its upstream?

Does the zen-browser upstream keep up with Firefox? If Firefox has a breaking/major change, can the Zen browser developers have a patch ready quickly?

2. Can Nixpkgs maintainer have patches merged in a timely manner?

This means that there must be AT LEAST one committer as maintainer. The bot is not reliable for security patches. But even that is not enough, as time has shown several times. 


Merging new browsers to Nixpkgs has a very high standard, and even well known forks (LibreWolf) have struggled to meet the demands. 

As this stands, this PR cannot be merged. This is a new browser, and you are brand-new to Nixpkgs. I will not close this PR yet, but the burden of proof is on upstream and an active maintainer signing up as a package maintainer. 

Edit;

For context, this is not the first zen-browser attempt
#347222
#496647
#363992
One was reverted, another was closed. Zen historically has not tracked upstream Firefox very well (at one point it was around a month behind, which is very unacceptable).
