From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-spice: format
Date: Fri, 25 Jul 2025 18:32:46 +0000
Message-ID: <428350.c3119927182@nixpkgs.nixlore.dev>
In-Reply-To: <428350@nixpkgs.nixlore.dev>
References: <428350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428350#issuecomment-3119927182
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re:

> Unless there's some way to "expire" all these known stale checks?

I suppose we could change the name of the required job again, at the expense of annoying people a bunch. Changes that touch existing code in a way that could cause issues will become conflicted, so it’s only new code that is particularly problematic.
