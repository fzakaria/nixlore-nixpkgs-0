From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Thu, 14 May 2026 05:20:47 +0000
Message-ID: <515651.c4447811471@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#issuecomment-4447811471
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ended up spending an hour fighting this
i did squash the version bumps into one commit to reduce noise, but now all of them are referenced

this is a bit awkward because version bumps made it into release without the tmpdir feature, so i just tried to insert it logically at a similar point.

this is the previous commit range with the 5 squashed commits:
https://github.com/stealthybox/nixpkgs/compare/985d3148e126a5c0ef47e01f3378f7277edc8af5..db706d4c772a43437188e256bf194bb8a2b28959

i'm force pushing the new 9 commits now.
