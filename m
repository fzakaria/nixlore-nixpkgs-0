From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDotnetModule: requite useRuntime for `--runtime` flag in configurePhase
Date: Thu, 27 Nov 2025 16:14:06 +0000
Message-ID: <464114.c3586629873@nixpkgs.nixlore.dev>
In-Reply-To: <464114@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114#issuecomment-3586629873
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain what goes wrong with iceshrimp when the flag is passed?

I'm not familiar enough with dotNet to explain why including `--runtime` causes a build failure. Perhaps @hesiod could explain this? I discovered this inconsistency by comparing the custom phases in his pull requests to the defaults in `dotnet-hook.sh`.

> We need to make sure this doesn't break fetch-deps for anything, as well as testing that everything builds.

I had hoped that the automated tests would be able to catch this.
