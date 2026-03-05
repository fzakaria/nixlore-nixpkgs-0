From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment.pointerCursor: init module
Date: Thu, 05 Mar 2026 17:28:03 +0000
Message-ID: <496672.c4006545688@nixpkgs.nixlore.dev>
In-Reply-To: <496672@nixpkgs.nixlore.dev>
References: <496672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496672#issuecomment-4006545688
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Particularly, I am worried that this will break the default cursor expectations of desktop environments.

Can you elaborate? This module is disabled by default, so the default user experience of all desktop environments or greeters remains unchanged.

I'd assume users who goes out of their way to enable this *wants* a unified cursor theme everywhere, so no expectations should be broken there.
