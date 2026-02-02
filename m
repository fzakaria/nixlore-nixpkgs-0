From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarnConfigHook: Couldn't find the binary git
Date: Mon, 02 Feb 2026 21:53:19 +0000
Message-ID: <483500.c3837555059@nixpkgs.nixlore.dev>
In-Reply-To: <483500@nixpkgs.nixlore.dev>
References: <483500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483500#issuecomment-3837555059
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see, so now packaging `graphest` would not be a problem, but this issue about `yarnConfigHook` is still unsolved.

Correct. With all the information gathered here I believe an LLM will be able to fix the issue in `pkgs/build-support/node/fetch-yarn-deps/*.js`, but I don't have time this week to do it myself. It should be easy for the LLM to fix it because there are already lots of special handling of Git URLs there, and these just need to be tweaked a little bit for this case. If you are willing to work on that, it'd be nice. Beware that it will be expensive though to verify the change doesn't break anything.
