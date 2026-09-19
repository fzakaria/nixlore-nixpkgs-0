From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad: fix auto_connect failures
Date: Sat, 19 Sep 2026 20:52:45 +0000
Message-ID: <564824.c5745220028@nixpkgs.nixlore.dev>
In-Reply-To: <564824@nixpkgs.nixlore.dev>
References: <564824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564824#issuecomment-5745220028
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't like the idea of fetching this from the web archive. I was using `mullvad-api` in a custom fetcher in order to acquire the relay list, but indeed that has the same problem as just fetching it from the non-archived version, so for now I think the web archive is our only choice, but I would like a second opinion on this.
> 
> I do wonder if upstream can be persuaded in the future to just include that in the repo.

I probably should have noticed this earlier but hidden in a sub-directory of `dist-assets` was the relay list file. I had previously assumed that the source archive for a fixed-point release would be identical to the source repository itself (thus searched only the repository), but that does not appear to be the case.
