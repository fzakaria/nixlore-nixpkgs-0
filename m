From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] npins: 0.4.1 -> 0.5.0
Date: Mon, 06 Jul 2026 18:34:46 +0000
Message-ID: <538719.r4638732436@nixpkgs.nixlore.dev>
In-Reply-To: <538719@nixpkgs.nixlore.dev>
References: <538719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538719#pullrequestreview-4638732436
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/522644#issuecomment-4526488562:
> > since 0.5.0 was cut right after making this PR, is there a reason you didn't upgrade directly to it? should it be a separate PR?
> 
> The hope is/was that this would have been merged before the [26.05 branch off](https://github.com/NixOS/nixpkgs/issues/503391) so that stable users could keep using a non breaking version and then update it to 0.5.0 afterwards for unstable users. 

I'm not heavily against updating the 26.05 version to `0.5.0` but I don't think it aligns with the stability guarantees that NixOS versions generally provide to do so.
