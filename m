From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Thu, 25 Dec 2025 11:40:54 +0000
Message-ID: <470774.c3691354968@nixpkgs.nixlore.dev>
In-Reply-To: <470774@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#issuecomment-3691354968
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note for myself: I did not add plugin updates here, I expect #470147 to be merged first, if we backport this we should also run the plugin update script for the backport.
> 
> I'm removing the label to do a manual backport later.

SGTM. I've ~~queued~~ merged #470147.

When backporting, you'll probably end up cherry picking this and doing a separate "update plugins" commit with a `Not-cherry-picked-because` tag. The same will apply to future updates, I imagine.

> Not-cherry-picked-because: plugins are only maintained on 25.11

Or 

> Not-cherry-picked-because: plugins have been dropped in 26.05
