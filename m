From: "vojkovic" <vojkovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: 0-unstable-2026-04-11 -> 0-unstable-2026-05-16
Date: Sat, 13 Jun 2026 04:06:01 +0000
Message-ID: <512020.c4697429929@nixpkgs.nixlore.dev>
In-Reply-To: <512020@nixpkgs.nixlore.dev>
References: <512020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512020#issuecomment-4697429929
X-GitHub-Login: vojkovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 @999eagle - Can you please fix the version string? SearXNG doesn't use preceding 0s in the month.

i.e. `2026.05.16+dce3bb69`, the normal version string would be `2026.5.16+dce3bb69`.

I noticed this issue in https://github.com/searxng/searx-instances/issues/734#issuecomment-4693431773

It should be a small change in how you generate VERSION_STRING in version_frozen.py.
