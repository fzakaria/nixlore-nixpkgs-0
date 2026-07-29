From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] warpgate: 0.23.4 -> 0.26.1
Date: Wed, 29 Jul 2026 13:50:47 +0000
Message-ID: <546949.c5118662221@nixpkgs.nixlore.dev>
In-Reply-To: <546949@nixpkgs.nixlore.dev>
References: <546949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546949#issuecomment-5118662221
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alemonmk one thing to look at when we consider a backport is whether migration is seamless. One of major releases included a migration note but it was not immediately clear to me if it requires existing users to change their configuration to make it work, or it's just nice to have. Perhaps you could take a look at the operational safety of such a backport.

The note is: 

> If you use domain binding with SSO and want to use the bound domain for the SSO return URL, you'll need to set the new return_url_domain option to host_header - see more at https://warpgate.null.page/sso/#domain-handling
