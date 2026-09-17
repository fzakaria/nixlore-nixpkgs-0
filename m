From: "misaka10987" <misaka10987@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change WeChat Linux download URLs to GitHub releases
Date: Thu, 17 Sep 2026 02:11:14 +0000
Message-ID: <563743.c5707383020@nixpkgs.nixlore.dev>
In-Reply-To: <563743@nixpkgs.nixlore.dev>
References: <563743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563743#issuecomment-5707383020
X-GitHub-Login: misaka10987
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In addition to retargeting your PR, please also make sure you follow our contribution guidelines and LLM policy, and check those boxes when you have!
> 
> commit should be something like `wechat: change linux src to github release` in order to follow our commit guidelines

Sorry. I'm new to NixOS. I'll revise this later when I can access my NixOS machine.

> There's a higher risk of supply chain attack fetching from a third party github repo than archive.org.

I don't think this would be a big problem because we're only replacing the download source and an attacker can do nothing but break this package without cracking SHA-256.
