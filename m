From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.12.0 -> 2.13.0
Date: Sat, 08 Aug 2026 12:57:36 +0000
Message-ID: <550209.c5226202677@nixpkgs.nixlore.dev>
In-Reply-To: <550209@nixpkgs.nixlore.dev>
References: <550209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550209#issuecomment-5226202677
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it might be a simple __darwinAllowLocalNetworking option to fix this?

The package already has that set, but looking at the logs, it seems to have issues with local networking. I'm not sure how this fix this yet, I'll dig into upstream's diffs
