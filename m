From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages: add tests for elm compiler and related tooling
Date: Fri, 13 Nov 2026 02:59:10 +0000
Message-ID: <586525.c6842473262@nixpkgs.nixlore.dev>
In-Reply-To: <586525@nixpkgs.nixlore.dev>
References: <586525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586525#issuecomment-6842473262
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that `nixpkgs-review` ([if I remember to run it :(](https://github.com/NixOS/nixpkgs/pull/541199#issuecomment-5409844081) ) would tell us what doesn't _build_ with a new Elm version.

I think it's nice to know when something builds but can't pass a simple runtime smoke test though.  To me that's the main advantage of this.

You're right that each project has its own tests, but doing a simple smoke test like this in nixpkgs is, to me, an easier way to get a high level "lay of the land".

I have not investigated what would be involved in running each utility's upstream test suites in a `checkPhase` in each derivation.  Maybe that'd be a better approach, I'm not sure.
