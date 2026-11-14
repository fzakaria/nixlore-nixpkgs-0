From: "gegnep" <gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grimoire-deadlock: init at 1.35.1
Date: Sat, 14 Nov 2026 00:50:10 +0000
Message-ID: <519608.c6868809734@nixpkgs.nixlore.dev>
In-Reply-To: <519608@nixpkgs.nixlore.dev>
References: <519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519608#issuecomment-6868809734
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also updated vpkmerge and fixed the commit names.
> 
> question for [@gegnep](https://github.com/gegnep): does vpkmerge-cli need to be kept at the version that's used by the upstream grimoire flake? i held back on updating it to 0.30.1 because girmoire's flake depended upon the previous version. if I had build this grimoire package with the more up-to-date vpkmerge, would it be okay?

@justDeeevin dosen't need to match exactly, treat upstreams pin as a min floor: `vpkmerge-cli` >= `VPKMERGE_VERSION` in [scripts/fetch-vpkmerge.mjs](https://github.com/Slush97/grimoire/blob/main/scripts/fetch-vpkmerge.mjs) upstream. newer is fine when release notes dont change existing commands
