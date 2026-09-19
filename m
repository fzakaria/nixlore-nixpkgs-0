From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sat, 19 Sep 2026 10:46:27 +0000
Message-ID: <564824.r5255420431@nixpkgs.nixlore.dev>
In-Reply-To: <564824@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#pullrequestreview-5255420431
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the idea of fetching this from the web archive. I was using `mullvad-api` in a custom fetcher in order to acquire the relay list, but indeed that has the same problem as just fetching it from the non-archived version, so for now I think the web archive is our only choice, but I would like a second opinion on this.

I do wonder if upstream can be persuaded in the future to just include that in the repo.
