From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Sun, 01 Mar 2026 13:17:45 +0000
Message-ID: <489526.c3979941896@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-3979941896
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac Thanks for the digging. First off, I first want to see deno using a source-built librusty_v8. I'd generalize it so other packages can reuse this recipe and even versions (if they are identical). I also agree librusty_v8 should rather not be offered as a named package in the packageset, but only as dependency for other packages. At first, we can generalize it so spacetimedb can reuse it, and maybe expand further down the road.

Do you have any feedback to the PR at hand, building librusty_v8 from source for deno? :)
