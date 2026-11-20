From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ament-cmake: init at 2.9.0, python3Packages.ament-index-python: init at 1.14.0, ament-lint: init at 0.21.0
Date: Fri, 20 Nov 2026 16:55:23 +0000
Message-ID: <517456.r5995884704@nixpkgs.nixlore.dev>
In-Reply-To: <517456@nixpkgs.nixlore.dev>
References: <517456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517456#pullrequestreview-5995884704
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A couple of things that apply generally:

This PR doesn't currently satisfy the commit conventions. Each package addition, and each logical change to xacro needs to be its own commit.

Unfortunately, because GitHub doesn't have a way to mark each individual comment as either blocking or non-blocking, I have to use the request changes button here since there is some blocking feedback. There's not a lot _of_ blocking feedback, but I didn't do a good job of making 'stuff you should consider changing' distinct from 'stuff you have to change', so if any given thing is unclear don't hesitate to ask.

This is quite a large PR. I think it's justified in this instance but it's right on the edge of what's reasonable IMO. However, the changes to `xacro` are not actually blocking for the bulk package additions and agruably *should* be split into their own PR. I'd be happy to review it if you ping me.
