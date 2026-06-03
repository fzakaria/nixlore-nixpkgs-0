From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 2.54.0 -> 2.56.0
Date: Wed, 03 Jun 2026 00:05:01 +0000
Message-ID: <521971.c4607962969@nixpkgs.nixlore.dev>
In-Reply-To: <521971@nixpkgs.nixlore.dev>
References: <521971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521971#issuecomment-4607962969
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't the implication with that that the build failure only happens on the current version and that it's fixed in the version this PR updates to?

No. It's a nondeterministic test. It will start failing again roughly one year from now. This PR temporarily fixes it because the version bump brings in scaleway/scaleway-cli#5567, which simply kicks the can down the road.
