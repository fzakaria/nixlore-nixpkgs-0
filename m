From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix GOFLAGS for structuredAttrs
Date: Thu, 01 Jan 2026 18:34:53 +0000
Message-ID: <470709.c3703981572@nixpkgs.nixlore.dev>
In-Reply-To: <470709@nixpkgs.nixlore.dev>
References: <470709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470709#issuecomment-3703981572
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason we’re inheriting `preBuild` in the deps drv to begin with? Maybe we should just remove it for everyone?

(Side note: *why* does this change break running `preBuild` in these drvs? I haven’t gotten a chance to debug at all yet, but I imagine the value of `GOFLAGS` somehow changed in an important way, even if unintentional?!)
