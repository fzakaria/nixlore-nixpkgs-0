From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Thu, 10 Sep 2026 21:53:42 +0000
Message-ID: <560589.c5625944224@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5625944224
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem like WEBKIT_DEBUG=Network is a thing, I get errors about "Unknown logging channel: Network"

Yeah, I think it's a version dependent logging channel, could you please try with `WEBKIT_DEBUG=All` instead?  For sure it might be more verbose but it's fine
