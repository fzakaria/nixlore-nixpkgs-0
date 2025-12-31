From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: crowdsec: crowdsec-update-hub can't restart crowdsec
Date: Wed, 31 Dec 2025 12:00:43 +0000
Message-ID: <473707.c3702071948@nixpkgs.nixlore.dev>
In-Reply-To: <473707@nixpkgs.nixlore.dev>
References: <473707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473707#issuecomment-3702071948
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvm. Thanks to [this answer](https://serverfault.com/a/1197553/599609) we have a solution now. However, I'm wondering if a `reload` is preferrable (which fails on my machine because there is nothing to reload at the moment, lol) or to `restart` the crowdsec service where I'm [waiting for an answer](https://www.reddit.com/r/CrowdSec/comments/1q0b6wh/restart_crowdsec_after_cscli_hub_update_needed/).
