From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Mon, 02 Mar 2026 18:38:51 +0000
Message-ID: <495637.c3986169579@nixpkgs.nixlore.dev>
In-Reply-To: <495637@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#issuecomment-3986169579
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ~1. The devpi-server work needs to be in its own commits (possibly multiple commits that build on each other due to teh significant reorganization).~ (Edit: Sorry, must have replied to the wrong comment. This was regarding the `markdown-renderer` not being needed)
> 
> @sarahec what makes you think that? As far as I can see, it's used in the web-views of the python packages devpi-server hosts: https://github.com/devpi/devpi/blob/d4fd61dc4c4a285773de40c981740fb71bc09001/web/devpi_web/views.py#L13

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

"Create one commit for each logical unit." If you're changing devpi-server, that should be in at least one of your commits (possibly more as you're making extensive changes.) Commits should include enough information in the title and/or description to understand what's happening.
