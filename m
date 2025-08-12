From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Tue, 12 Aug 2025 17:01:29 +0000
Message-ID: <427944.c3180229927@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3180229927
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still a problem for torch which has a hard dep on it, a patch to get CK to do a header only or no kernel build would help with building for gfx9-generic only. I may try to add that later. We have a similar workaround for hipblaslt.

I was actually hoping to use torch - is it not enough to [disable CK](https://github.com/pytorch/pytorch/blob/94b91a876327820a4bb6f5d39d156f13f2553ab6/docs/source/notes/hip.rst#enablingdisabling-rocm-composable-kernel) for these targets?
