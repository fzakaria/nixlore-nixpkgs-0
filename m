From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Mon, 18 Aug 2025 11:39:13 +0000
Message-ID: <430176.c3196294565@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176#issuecomment-3196294565
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand what you mean. Can you clarify the problem specifically?
> 
> this => what?

Sorry, specifically talking about https://github.com/NixOS/nixpkgs/pull/430176/commits/70f1d94f7143eca6ca84d36b43f3e37e7e52cbac 

The versioned Go builders should be explicitly used as input instead of overriding in all-packages.nix, and the reason to do so should be documented.
