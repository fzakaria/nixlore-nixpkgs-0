From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrizer: 0.2 -> 0.3
Date: Fri, 05 Sep 2025 14:52:52 +0000
Message-ID: <430623.c3258635927@nixpkgs.nixlore.dev>
In-Reply-To: <430623@nixpkgs.nixlore.dev>
References: <430623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430623#issuecomment-3258635927
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex actually, on further investigation, I think the issue with `fetchpatch2` is just the one described in the warning here: https://github.com/NixOS/nixpkgs/pull/416950/files

The patch does contain such short hashes.

So, perhaps just modifying the request URL to be `.patch?full_index=1` will suffice to fix this PR.
