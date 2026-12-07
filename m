From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: update to 15.0.0
Date: Mon, 07 Dec 2026 04:23:06 +0000
Message-ID: <579097.c7471696530@nixpkgs.nixlore.dev>
In-Reply-To: <579097@nixpkgs.nixlore.dev>
References: <579097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579097#issuecomment-7471696530
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are not migrating to `fetchurl` after all, do not mention it in the PR title and the commit message.
> 
> There are a lot of `fetchurl`s in nixpkgs that fetch not legally redistributable sources. They are not stored on the binary cache. Therefore, I don't think legal issues should prevent the usage of `fetchurl` for `wolfram-engine`. However, there is the concern of reproducibility of the download link as mentioned in [#450869 (comment)](https://github.com/NixOS/nixpkgs/issues/450869#issuecomment-4636184396).

fixed... maybe we should find some examples to show links from fetchurl is stable or not?
