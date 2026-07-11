From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] nh-unwrapped: 4.3.2 -> 4.4.0
Date: Sat, 11 Jul 2026 15:21:53 +0000
Message-ID: <538596.c4947092901@nixpkgs.nixlore.dev>
In-Reply-To: <538596@nixpkgs.nixlore.dev>
References: <538596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538596#issuecomment-4947092901
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream claims that `x86_64-darwin` is no longer supported. It works now, but future updates need to be confirmed against `x86_64-darwin` in the release branch to be sure.

I'll also note that this new version has some breaking changes in `search` command. Strictly speaking, it's not backport material.
