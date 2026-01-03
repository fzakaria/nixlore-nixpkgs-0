From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils.makeVimPackageInfo: to help deal with plugin dependencies
Date: Sat, 03 Jan 2026 23:08:40 +0000
Message-ID: <474920.c3707433299@nixpkgs.nixlore.dev>
In-Reply-To: <474920@nixpkgs.nixlore.dev>
References: <474920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474920#issuecomment-3707433299
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At the same time, we don't want to collate them automatically within the nvim-treesitter.withPlugins thing, because then people sometimes have multiple sources and get stuck with duplicates, (however an option for collating them within the nvim wrapper function would be fine, because that would be happening at the end)

This is just a temporary thing, as since the update to the main branch, we have started to ship queries and parsers separately, which has almost doubled the number of paths added to runtimepath. We absolutely should do it in the wrapper.
