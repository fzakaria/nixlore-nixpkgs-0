From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: fix build
Date: Sat, 11 Jul 2026 13:35:16 +0000
Message-ID: <540391.c4946219981@nixpkgs.nixlore.dev>
In-Reply-To: <540391@nixpkgs.nixlore.dev>
References: <540391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540391#issuecomment-4946219981
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Done :)

Thanks!

> LGTM. Not sure if making an external network call to Gento is better than adding a local patch but both works.

I think in general it's [preferred not to vendor patches if they have a stable URL](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches), and only use patches in tree when it's for something that specifically affects nixpkgs?
