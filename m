From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Mon, 25 Aug 2025 17:22:11 +0000
Message-ID: <425560.c3221108589@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3221108589
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckoehler note it's in `tests/fixtures/sample-code-base/sample.js`. I wouldn't expect sample code to be maintained to the same standard as the rest of the code.

Is this an issue when you build it for a local system or is this showing up in Hydra? How recent is your system (e.g. unstable, updated on XX-XX-2015 or stable XX-XX?" In any case, `tests/fixtures/sample-code-base` should be added to `disabledTestPaths`. 

Are you open to submitting a PR or opening an issue?
