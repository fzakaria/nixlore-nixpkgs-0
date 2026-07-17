From: "alorans" <alorans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: fix inline javascript escaping for xhtml
Date: Fri, 17 Jul 2026 23:52:46 +0000
Message-ID: <542970.c5008621042@nixpkgs.nixlore.dev>
In-Reply-To: <542970@nixpkgs.nixlore.dev>
References: <542970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542970#issuecomment-5008621042
X-GitHub-Login: alorans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apart from that why do you need to serve as xhtml?

I don't know. It was like that before I made this change. I was wondering the same thing, but I thought it would be better not to change it (you know, Chesterton's Fence). You could probably do some snooping with git blame, etc. to figure out when and why the package started using xhtml.

I agree that adding a smoke test for this sort of error would be beneficial. I personally wouldn't know how to add one, however...
