From: "lwb-2021" <lwb-2021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add settings autoGenerateKeys & autoEnrollKeys
Date: Fri, 06 Mar 2026 16:22:39 +0000
Message-ID: <486777.c4012696674@nixpkgs.nixlore.dev>
In-Reply-To: <486777@nixpkgs.nixlore.dev>
References: <486777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486777#issuecomment-4012696674
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like this should be replacing `createAndEnrollKeys`, but then we would need an option to customize the flags passed to `sbctl enroll-keys`...
> 
> @JohnRTitor @lzcunt Any thoughts on this?

I've deleted `createAndEnrollKeys` and replaced its usage in limine test. Tests runs well on my machine
