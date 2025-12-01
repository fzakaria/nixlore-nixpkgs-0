From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: disable autologs by default
Date: Mon, 01 Dec 2025 16:20:11 +0000
Message-ID: <466799.c3597474356@nixpkgs.nixlore.dev>
In-Reply-To: <466799@nixpkgs.nixlore.dev>
References: <466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466799#issuecomment-3597474356
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't that a path used in runtime? And `/build` isn't guaranteed to be there, for example it isn't the case for darwin.

I see. I wasn't aware of that.

> I still don't understand what you want to achieve here.

To not use `/tmp` to store the logs, given they may contain sensitive data, as [this comment](https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2573190952) argues. Perhaps a better solution is to not change the logdir at all.
