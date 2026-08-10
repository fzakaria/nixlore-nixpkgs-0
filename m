From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Mon, 10 Aug 2026 08:25:37 +0000
Message-ID: <550720.c5237729184@nixpkgs.nixlore.dev>
In-Reply-To: <550720@nixpkgs.nixlore.dev>
References: <550720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550720#issuecomment-5237729184
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Skimming the release notes, this seems like it has breaking changes to their command line api coming from `v3.10.0`. I'm not sure this follows [the criteria for backporting](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases)

Yeah, v4 implies breaking changes.

If it's only additions to the CLI we could backport but if there are any changes/removals for v3 cli going into v4 we wont backport (maybe excluding the case of security fixes being too much effort to backport or an upstream service being required and the old version not working with remote)

If it's 100% compatible we can consider re-opening
