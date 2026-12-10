From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Thu, 10 Dec 2026 15:26:16 +0000
Message-ID: <598096.c7591035021@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7591035021
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (interestingly they're also making an effort to _block_ PQ X.509 certificates via CT log restrictions, on top of requiring MTCs, but not relevant here)
> 
> CT logs won't support PQ certificates (accepting PQ certs will make them fall over). This means that the only sustainable route to a PQ WebPKI with transparency means that we need to do MTCs.

I know, MTCs are clearly the better approach (Apple, Cloudflare, Let's Encrypt and Mozilla are all aligned on this as well), but some people don't like that Chrome won't let PQ X.509 certs start rolling out in the meantime. This means the public web is stuck waiting on MTCs for any form of PQ certs, which won't be until 2027.
