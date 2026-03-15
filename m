From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 15 Mar 2026 13:46:07 +0000
Message-ID: <478109.r3950129679@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#pullrequestreview-3950129679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So the two things missing that I'm seeing is @KiaraGrouwstra's note on `containers` missing as _module.arg and a comment needing an update. Rest is good from my view, hence I'm approving.

Thanks a lot for the work and bearing with me as reviewer!

@kmein while you're at it, you may want to consider retargeting this to staging-nixos since this PR would be qualified to go through that branch instead (this is way faster than having this go through all of staging).
cc @k900 @zowoq as a heads-up since it's usually you merging this into master.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
