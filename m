From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule: 3.0.0 -> 3.0.1
Date: Mon, 29 Jun 2026 11:41:28 +0000
Message-ID: <535190.c4832068615@nixpkgs.nixlore.dev>
In-Reply-To: <535190@nixpkgs.nixlore.dev>
References: <535190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535190#issuecomment-4832068615
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not very familiar with the backport strategies as I use exclusively unstable but considering that:
- 2.3 -> 3.0 is a seemlingly big change
- nix makes it easy to fetch the newest version from unstable while remaing on stable

It doesn't look like a backport except if amule 2.3 doesn't work at all. If amule 3.0.0 supports a new platform I am not sure about the policy but for the reasons stated earlier I still think it's not abackport.
