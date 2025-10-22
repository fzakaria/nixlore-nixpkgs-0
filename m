From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wanderer: init at 0.21.0, nixos/wanderer: init
Date: Wed, 22 Oct 2025 17:10:45 +0000
Message-ID: <445238.c3433375896@nixpkgs.nixlore.dev>
In-Reply-To: <445238@nixpkgs.nixlore.dev>
References: <445238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445238#issuecomment-3433375896
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 I applied your suggestions, plus/minus some required tweaks. `DynamicUser` is implemented as well.

I've added a third commit with my WIP for the "about" section setting, though unfortunately, it does not appear to be working, the second `BindPath` does not appear to have an effect. If you have a suggestion here I'd be grateful, otherwise I'll just drop the commit for now.

Oh, and thank you for the thorough review!!
