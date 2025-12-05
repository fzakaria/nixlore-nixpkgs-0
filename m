From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashinfer: jit broken
Date: Fri, 05 Dec 2025 03:23:40 +0000
Message-ID: <443227.c3615151817@nixpkgs.nixlore.dev>
In-Reply-To: <443227@nixpkgs.nixlore.dev>
References: <443227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443227#issuecomment-3615151817
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround:  set LIBRARY_PATH (not LD_LIBRARY_PATH) to the location of libcudart.so .  I think it can be solved by adding a wrapper.  I'm testing out an override for that now
