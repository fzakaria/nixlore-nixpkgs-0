From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.3.0 -> 5.4.1
Date: Mon, 16 Mar 2026 22:39:06 +0000
Message-ID: <498277.c4071083195@nixpkgs.nixlore.dev>
In-Reply-To: <498277@nixpkgs.nixlore.dev>
References: <498277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498277#issuecomment-4071083195
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for updating the PR to `v5.4.1` @Ramblurr.
> 
> Also, I totally missed the `_secret` thing. But now I don't see any needed changes in the NixOS module.
> 
> @NickCao can you clarify what you meant?

I'm just saying the upstream diff shows a new field `API_KEY` in the `.env` file, so it seems we don't have to do anything to support it. No change to the module is needed then.
