From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: 1.200 -> 1.301
Date: Wed, 17 Sep 2025 23:15:06 +0000
Message-ID: <437011.c3304815298@nixpkgs.nixlore.dev>
In-Reply-To: <437011@nixpkgs.nixlore.dev>
References: <437011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437011#issuecomment-3304815298
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried to build this locally to review the PR, but `curl` does not download the source. I think that it is because the url redirects. Does anyone else have this issue?
> 
> 
> 
> The source is quite large, are you sure curl is not just taking a long time?

The download speed is shown in `curl` being zero. I can get it to download if I use the redirected url but not the url defined in the derivation.
