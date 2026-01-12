From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add pygobject3 and dbus-python to keyd-application-mapper script dependencies
Date: Mon, 12 Jan 2026 16:49:46 +0000
Message-ID: <478140.r3651736305@nixpkgs.nixlore.dev>
In-Reply-To: <478140@nixpkgs.nixlore.dev>
References: <478140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478140#pullrequestreview-3651736305
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've never used the application-specific mapper myself (I only really maintain the base package), but I'm under the impression that the support from the keyd module for it is finicky at best.
I'm not worried that this will break any existing working setups, and it seems like it should fix some, so I'm fine approving this.

(As an aside, if you are up to supporting application-specific mapper, even just on KDE, I would definitely appreciate a co-maintainer.)

Reviewed-by: alfarelcynthesis <alfarelcynthesis@users.noreply.github.com>
