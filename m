From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: missing link numbering
Date: Tue, 09 Jun 2026 19:33:50 +0000
Message-ID: <530031.c4663340431@nixpkgs.nixlore.dev>
In-Reply-To: <530031@nixpkgs.nixlore.dev>
References: <530031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530031#issuecomment-4663340431
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I'm trawling through diffs and I finally found something: `wrapGAppsHook3` doesn't seem to be working with `__structuredAttrs` since the log output is missing "Wrapping program …" lines. It seems like this is being fixed in staging (#511330), so I'm not sure it's worth reverting just to make this change again when staging is merged.
