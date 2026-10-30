From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: 1.0.98 -> 1.0.105
Date: Fri, 30 Oct 2026 10:26:09 +0000
Message-ID: <580161.c6520472118@nixpkgs.nixlore.dev>
In-Reply-To: <580161@nixpkgs.nixlore.dev>
References: <580161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580161#issuecomment-6520472118
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @me-and thanks for starting that work, I didn't realize that's why the new libraries were required. I'll see if I can carve out some time today to try that out.

Thank you! I'm not entirely convinced voice mode is something that makes a massive amount of sense for a terminal application, so if including it adds much to the closure size we might want to provide a way for users to decide whether they want that function or not, akin to e.g. the `git` package's `withSsh` option.
