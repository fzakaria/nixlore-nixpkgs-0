From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.18.2 -> 0.19.4
Date: Wed, 22 Oct 2025 01:19:28 +0000
Message-ID: <454144.c3430120425@nixpkgs.nixlore.dev>
In-Reply-To: <454144@nixpkgs.nixlore.dev>
References: <454144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454144#issuecomment-3430120425
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the tests are flaky upstream @MattSturgeon , unfortunately. Sometimes they fail, presumably due to concurrency.

I wouldn't recommend merging though- Stardew Valley is broken on Linux & macOS (for everyone) in the current release.

Although it's already been patched on 'main', I'm not sure if there will be a hotfix release. It's not up to me.

Notably- Linux isn't 'officially supported' anymore- higher ups chose to drop it to focus only on majority ~90% of the users instead. Cuts include Linux, Epic, Xbox, etc. the small platforms. Unfortunately, I had no say in the matter.

So I don't know if there'll be a hotfix, even if it's a 10 minute job as is as we're not supposed to be supporting it in the first place. May be better to wait for next release.
