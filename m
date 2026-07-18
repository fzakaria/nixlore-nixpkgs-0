From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: add fetchFromHuggingFace
Date: Sat, 18 Jul 2026 13:23:50 +0000
Message-ID: <506303.c5011418356@nixpkgs.nixlore.dev>
In-Reply-To: <506303@nixpkgs.nixlore.dev>
References: <506303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506303#issuecomment-5011418356
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just pushed an update that follows @Eveeifyeve 's suggestion and adds some abstraction to add support for Xet in the future.

>     * `backend = "xet"` -> Uses Xet Backend
> 
>     * `backend = "lfs"` -> Uses LFS Backend.
> 
>     * `backend unspecified` -> Default to Xet (as it's the default on huggingface).
> 
> 
> because it would make a user potentially confused on what backend the fetcher is using.
